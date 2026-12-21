///|
/// DNS wire-format domain name. Labels remain bytes so decoding does not
/// assume a particular text encoding. Construct names with `from_labels`.
pub struct Name {
  priv labels : Array[Bytes]
}

///|
pub fn Name::from_labels(labels : Array[Bytes]) -> Name? {
  if labels.length() > 127 {
    return None
  }
  let mut wire_length = 1
  for label in labels {
    if label.length() == 0 || label.length() > 63 {
      return None
    }
    wire_length += label.length() + 1
  }
  if wire_length > 255 {
    return None
  }
  Some({ labels: labels.copy(), })
}

///|
/// Return a copy of the labels so callers cannot mutate a validated name.
pub fn Name::labels(self : Name) -> Array[Bytes] {
  self.labels.copy()
}

///|
pub fn Name::encode(self : Name) -> Bytes {
  let out : Array[Byte] = []
  for label in self.labels {
    out.push(label.length().to_byte())
    for byte in label {
      out.push(byte)
    }
  }
  out.push(b'\x00')
  Bytes::from_array(out)
}

///|
/// Decode one uncompressed DNS name starting at `offset`.
/// The returned offset points immediately after the terminating zero byte,
/// allowing callers to continue parsing a question or resource record.
/// Compression pointers need message context and are rejected here.
pub fn decode_name(packet : Bytes, offset : Int32) -> (Name, Int32)? {
  if offset < 0 || offset >= packet.length() {
    return None
  }
  let labels : Array[Bytes] = []
  let mut pos = offset
  let mut wire_length = 1
  let mut done = false
  while !done {
    if pos >= packet.length() {
      return None
    }
    let size = packet[pos].to_int()
    pos += 1
    if size == 0 {
      done = true
    } else if size >= 192 || size > 63 || size > packet.length() - pos {
      return None
    } else {
      wire_length += size + 1
      if wire_length > 255 {
        return None
      }
      labels.push(Bytes::from_array(packet[pos:pos + size].to_array()))
      pos += size
    }
  }
  Some(({ labels, }, pos))
}

///|
pub fn Name::to_wire(self : Name) -> Bytes {
  self.encode()
}
