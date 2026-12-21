# API contract

`proto.Name::from_labels` rejects empty labels, labels over 63 bytes, and names over 255 wire bytes. It copies input labels. `encode` returns DNS wire format ending in zero. `decode_name` accepts only uncompressed names and returns the offset after the terminator; malformed, truncated, pointer, and out of range inputs return `None`.
