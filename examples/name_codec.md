# DNS name codec example

The public name API validates labels before encoding them:

```moonbit
let name = @proto.Name::from_labels([b"api", b"example", b"com"]).unwrap()
let wire = name.encode()
let (decoded, next) = @proto.decode_name(wire, 0).unwrap()
assert_eq(decoded.encode(), wire)
assert_eq(next, wire.length())
```

The codec accepts raw label bytes, so applications decide how presentation text and escaping are handled.
