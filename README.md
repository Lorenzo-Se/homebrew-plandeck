# Homebrew tap for plandeck

```sh
brew install lorenzo-se/plandeck/plandeck
```

See [plandeck](https://github.com/Lorenzo-Se/plandeck).

## Releasing a new version

1. In the plandeck repository: `make release VERSION=v0.1.1`, tag and push `v0.1.1`, then
   `gh release create v0.1.1 dist/plandeck-v0.1.1-darwin-arm64.tar.gz`.
2. In `Formula/plandeck.rb`, set the version in `url` and `sha256` to the value `make release` printed.
3. Check it: `brew install lorenzo-se/plandeck/plandeck && brew test plandeck && brew audit --strict plandeck`
