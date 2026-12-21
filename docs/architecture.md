# Architecture

MoonDNS separates pure wire-protocol code from runtime-dependent networking.

- `proto/name`: validated DNS wire names and uncompressed name decoding; this is the current public implementation.
- Future `message`, `transport`, `resolver`, and `cli` packages will be added only after their APIs and tests are ready.

The public repository makes no cross-platform networking claims until each target has recorded build and runtime evidence.
