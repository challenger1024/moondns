///|
pub suberror NameError {
  InvalidName
}

///|
pub struct DnsName {
  priv wire : Bytes
}

///|
pub fn DnsName::from_labels(labels : Array[Bytes]) -> DnsName raise NameError {
  let out : Array[Byte] = []
  for label in labels {
    guard label.length() > 0 && label.length() <= 63 else { raise InvalidName }
    out.push(label.length().to_byte())
    for b in label {
      out.push(b)
    }
  }
  out.push(0)
  guard out.length() <= 255 else { raise InvalidName }
  { wire: Bytes::makei(out.length(), i => out[i]), }
}

///|
pub fn DnsName::to_wire(self : DnsName) -> Bytes {
  Bytes::makei(self.wire.length(), i => self.wire[i])
}
