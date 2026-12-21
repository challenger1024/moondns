# MVP scope

The first deliverable is a reusable DNS protocol core, followed by a small unicast query client.

## Planned protocol milestone

- Validate DNS labels and wire names.
- Encode and decode DNS headers, questions, resource records, and selected RDATA types.
- Bound input sizes and compression-pointer traversal.
- Return typed errors for malformed and truncated packets.
- Include deterministic vectors and malformed-input tests.

## Planned query milestone

- Send A/AAAA queries to an explicitly configured server over UDP.
- Validate response identifiers and questions.
- Support timeout and cancellation.
- Retry truncated UDP responses over TCP.
- Provide a local reproducible example.

These items are plans, not claims about current implementation. Recursive resolution, caching, DNSSEC validation, DoH/DoT/DoQ, authoritative DNS, mDNS, and DNS-SD are outside the current MVP.
