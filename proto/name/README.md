# DNS wire names

This package validates labels and total wire length, then exposes an immutable `DnsName` value for callers that need a checked wire name. Compression pointers are handled by a future message decoder because they require packet context.
