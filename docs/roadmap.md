# Roadmap

1. Complete the public DNS message model and wire codec with bounded parsing.
2. Add malformed-packet, compression, and boundary tests.
3. Verify independent package consumption.
4. Add bounded UDP queries and TCP fallback for truncated responses.
5. Add resolver policy and a small diagnostic example.

Recursive resolution, DNSSEC validation, DoH/DoT/DoQ, authoritative DNS, mDNS, and DNS-SD are outside the current scope.
