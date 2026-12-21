///|
test "wire name validates label boundaries" {
  let name = @name.DnsName::from_labels([b"example", b"com"])
  assert_eq(name.to_wire(), b"\x07example\x03com\x00")
  let rejected = try {
    ignore(@name.DnsName::from_labels([Bytes::make(64, b'a')]))
    false
  } catch {
    InvalidName => true
  }
  assert_true(rejected)
}

///|
test "wire name validates exact total length" {
  let valid = @name.DnsName::from_labels([
    Bytes::make(63, b'a'),
    Bytes::make(63, b'b'),
    Bytes::make(63, b'c'),
    Bytes::make(61, b'd'),
  ])
  assert_eq(valid.to_wire().length(), 255)
  let rejected = try {
    ignore(
      @name.DnsName::from_labels([
        Bytes::make(63, b'a'),
        Bytes::make(63, b'b'),
        Bytes::make(63, b'c'),
        Bytes::make(62, b'd'),
      ]),
    )
    false
  } catch {
    InvalidName => true
  }
  assert_true(rejected)
}
