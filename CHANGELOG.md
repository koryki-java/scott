# Changelog

All notable changes to this project are documented here.

## [Unreleased]

## [0.6.0] - 2027-01-01

### Changed

- **Breaking:** each table in `db.json` states its key as `primaryKey`, a list of columns, and `pkPos` at the columns is
  gone. A koryki-core that does not know `primaryKey` ignores it without a message and sees no key.
- `dept`, `emp` and `pet` say which column names a row: `nameColumns`. The `namePos` entries at the columns, which no
  koryki release read, are gone.

## [0.5.1] - 2026-12-05

### Added

- `emp.sum_sal_dallas` in `measures.json`: a measure that joins another table (`dept`), with its fixture.
- Fixtures `a13` to `a15` of the measures corpus (a measure passed through blocks), and real CTEs in `a10` and
  `a13`.
- The schema `ossie` of the fixture corpus: the `filter_direction` queries of the Ossie list, the cases that
  show where a measure's domain of its own differs from the shared one. The tests that read them are in the
  package `ai.koryki.measure.generator.ossie` of koryki-java/measures.
- The integrity test knows `flatsql` as a kind of golden.

### Changed

- The Gradle dependencies follow Dependabot's minor and patch group.

## [0.5.0] - 2026-11-27

First release: the SCOTT sample schema as a koryki catalog (`koryki-scott-catalog`) and as a DuckDB database
(`koryki-scott-duckdb`), built from Apache Ossie's `scott.sql`, with the measures corpus that checks the `agg()`
rewrite against the query compliance cases of Apache Ossie. Every published module ships a CycloneDX SBOM.
