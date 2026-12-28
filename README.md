# homebrew-sable

Homebrew tap for **Sable** — Beta / Experimental file encryption.

```sh
brew tap Edipcm-hash/sable
brew install sable
sable --version   # sable 2.4.0 (Beta / Experimental)
```

## Supported platforms

| Platform | Asset | Status |
|---|---|---|
| macOS 14+ arm64 (Apple Silicon) | `sable-v2.4.0-macos-native.zip` | published, built on macOS 15 |
| Linux x86_64 (glibc) | `sable-v2.4.0-linux-x86_64-gnu.zip` | published, built on Ubuntu |
| Linux arm64 (glibc) | `sable-v2.4.0-linux-aarch64-gnu.zip` | published, cross-built + QEMU-tested |
| macOS Intel (x86_64) | `sable-v2.4.0-macos-x86_64.zip` | published, x86_64 runner build + Rosetta-tested |
| Windows | — | use `install.ps1` from the main repo |

The formula pins the SHA-256 of the published ZIPs. Homebrew downloads the release
asset and installs the `sable` binary from its root. The binaries are **not code-signed**.

## Security status

Sable v2.4.0 is **Beta / Experimental**: no independent security audit, no external
testing, no production-use claim. Hybrid X25519 + ML-KEM-768 recipients are Sable
identities; `-R` SSH Ed25519 recipients are **classical-only (X25519, no ML-KEM)**.
See the [main repository](https://github.com/Edipcm-hash/sable) and
[SSH_KEYS](https://github.com/Edipcm-hash/sable/blob/main/docs/SSH_KEYS.en.md).

## Updating

Update `version`, both URLs and both `sha256` values in `Formula/sable.rb` after each
release. Verify the ZIP hashes against the release `SHA256SUMS` first.

The formula has not been run through `brew audit`/`brew test` in this environment
(no Homebrew on the release machine); treat the tap as a convenience channel, not a
security boundary.
