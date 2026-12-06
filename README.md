# itu-r-bt

Use this package when you write a Swift package for one of the ITU-R Recommendations of series BT (broadcasting service, television) and need the shared `ITU.R.BT` namespace to put it in. The `ITU-R BT` product declares one empty enum, `ITU.R.BT`, nested in the `ITU.R` namespace of the itu-r package. Each document's package extends it with that document's number, as itu-r-bt-709 does, so code from different packages meets under one name.

## Laws

- `ITU.R.BT` is an enum with no cases and no members. It cannot be made into a value; it only names a place for other packages' types.
- Importing `ITU-R BT` also imports `ITU-R`, which it re-exports.
