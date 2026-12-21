///|
test "name constructor copies caller labels" {
  let source = [b"example"]
  let name = Name::from_labels(source).unwrap()
  source[0] = b"invalid"
  assert_eq(name.encode(), b"\x07example\x00")
}

///|
test "name accessor returns a copy" {
  let name = Name::from_labels([b"example"]).unwrap()
  let labels = name.labels()
  labels[0] = b"invalid"
  assert_eq(name.encode(), b"\x07example\x00")
}

///|
test "decoder accepts a name followed by another field" {
  let packet = b"\x03api\x07example\x00\x00\x01"
  let (name, next) = decode_name(packet, 0).unwrap()
  assert_eq(name.encode(), b"\x03api\x07example\x00")
  assert_eq(packet[next:], b"\x00\x01")
}

///|
test "decoder rejects overlong names and offsets" {
  let too_long = b"\x3f" +
    Bytes::make(63, b'a') +
    b"\x3f" +
    Bytes::make(63, b'b') +
    b"\x3f" +
    Bytes::make(63, b'c') +
    b"\x3e" +
    Bytes::make(62, b'd') +
    b"\x00"
  assert_true(decode_name(too_long, 0) is None)
  assert_true(decode_name(b"\x00", -1) is None)
  assert_true(decode_name(b"\x00", 1) is None)
}

///|
test "root name is the shortest valid name" {
  let root = Name::from_labels([]).unwrap()
  assert_eq(root.encode(), b"\x00")
}

///|
test "decoder preserves nonzero offset" {
  let packet = b"\xff\x03api\x00"
  let (name, next) = decode_name(packet, 1).unwrap()
  assert_eq(name.encode(), b"\x03api\x00")
  assert_eq(next, 6)
}

///|
test "decoder rejects reserved label prefixes" {
  assert_true(decode_name(b"\x40\x00", 0) is None)
  assert_true(decode_name(b"\x80\x00", 0) is None)
}
