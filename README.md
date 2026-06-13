# Install

```bash
# need rustup-init, just, actionlint
brew install rustup-init just actionlint

rustup toolchain install stable
rustup toolchain install nightly
rustup component add rustfmt clippy --toolchain stable
rustup component add miri rustfmt clippy --toolchain nightly

```