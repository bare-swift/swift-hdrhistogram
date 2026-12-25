# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [1.0.1] - 2026-12-25

### Fixed

- Executables that use the package now link on Linux: the target links `libm`, which `Double.rounded()` and `squareRoot()` needs and nothing else provides without Foundation. Found by the ecosystem link check ([RFC-0058](https://github.com/bare-swift/bare-swift/blob/main/rfcs/0058-ci-integrity.md)).

## [1.0.0] - 2026-12-19

First stable release under the bare-swift stability policy (docs/stability.md). The public API is unchanged from 0.1.0.

### Changed
- `HdrHistogramError` is documented as non-frozen: later minor releases may add cases, so `switch` statements over it should include a `default:` case.
- CI now checks API stability against the latest tag on every pull request.
- Minimum toolchain raised to Swift 6.4 (`swift-tools-version: 6.4`), per [RFC-0044](https://github.com/bare-swift/bare-swift/blob/main/rfcs/0044-swift-6.4-toolchain-floor.md). CI now builds and tests on Swift 6.4 on macOS and Linux. No source or API changes.

## [0.1.0] - 2026-05-07

### Added
- `HdrHistogram` value type — Sendable, Foundation-free fixed-precision-per-decade quantile structure. Configurable `lowestDiscernibleValue` (default 1), `highestTrackableValue`, `significantValueDigits` (1–5).
- Recording: `record(_:)` (single sample), `record(_:count:)` (weighted), `record(corrected:expectedInterval:)` (Gil Tene's coordinated-omission correction).
- Queries: `valueAtPercentile(_:)` (0–100 scale), `valueAtQuantile(_:)` (0–1 alias), `count`, `mean`, `stdDeviation`, `min`, `max`, `isEmpty`, `recordedValueRange`.
- Merging: `add(_:)` — exact configuration match required; throws `mergeIncompatible` on mismatch.
- Reset: `reset()` — zero counts; keep layout.
- `HdrHistogramError` typed error enum (`invalidLowestDiscernibleValue`, `invalidHighestTrackableValue`, `invalidSignificantValueDigits`, `valueOutOfRange`, `invalidCount`, `invalidExpectedInterval`, `mergeIncompatible`).
- DocC documentation, full README example, NOTICE crediting upstream Rust `hdrhistogram` crate, Java HdrHistogram, and Gil Tene's algorithm work.

### Limitations (out of scope for v0.1)
- Iteration APIs (`recordedValues`, `allValues`, `linearBucketValues`, `logarithmicBucketValues`).
- V2 serialization (zlib over packed counts; will use swift-bytes when added).
- AtomicHistogram / ConcurrentHistogram — v0.1 is single-threaded.
- Recorder pattern (read-write split).
- DoubleHistogram (auto-resizing).
- HdrLogV2 (time-series histogram log format).
