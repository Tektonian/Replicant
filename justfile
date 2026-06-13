set shell := ["bash", "-cu"]

fmt:
    cargo fmt --all --check

clippy:
    cargo clippy --workspace --all-targets --all-features -- -D warnings

deny:
    cargo deny check

machete:
    cargo machete

test:
    cargo nextest run --workspace --profile ci

test-serial:
    cargo nextest run --workspace --profile serial

doc:
    cargo doc --workspace --no-deps

ci: fmt clippy deny machete test doc

coverage:
    cargo llvm-cov nextest --workspace --all-features --html

miri package:
    cargo +nightly miri test -p {{package}}

semver package:
    cargo semver-checks -p {{package}}

fuzz target:
    cargo +nightly fuzz run {{target}}