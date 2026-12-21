# MoonDNS

MoonDNS is an open source DNS protocol and unicast resolver project for MoonBit. Its current public implementation is an early DNS name codec; no resolver or network transport is implemented yet.

## Current implementation

The `proto` package provides validated DNS wire-name construction and uncompressed name decoding. It preserves labels as bytes and rejects invalid label and total-name lengths.

```sh
moon check
moon test
```

The current Native toolchain verification passes 8 tests. JavaScript/Wasm targets, Mooncakes installation, and network interoperability are not yet claimed.

## Scope

The next public milestone is a bounded DNS message codec with typed parse errors, followed by UDP A/AAAA queries and TCP fallback for truncated responses. Recursive resolution, DNSSEC, DoH/DoT/DoQ, authoritative DNS, mDNS, and DNS-SD are outside the current scope.

Experimental implementations, historical audits, and hackathon application material are maintained separately from the public source repository.

## Development

The repository is licensed under Apache-2.0. See [contributing](CONTRIBUTING.md), [security](SECURITY.md), [architecture](docs/architecture.md), and [roadmap](docs/roadmap.md).

## Example

See [examples/name_codec.md](examples/name_codec.md) for a complete wire-name round trip.
