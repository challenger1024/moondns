# Contributing

MoonDNS is early-stage. Please open an issue before making a large protocol or API change.

## Local checks

Install MoonBit, then run from this module root:

```sh
moon check
moon test
moon fmt
```

Keep changes scoped to one package and add focused tests for malformed and boundary inputs. Do not claim backend, interoperability, or distribution support without recording the exact environment and reproducible evidence.

## Scope

The public package is the supported project surface. Experimental implementations and historical notes are maintained outside this repository and are not stable APIs.
