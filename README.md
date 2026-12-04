# homebrew-macdoc

Homebrew tap for [macdoc](https://github.com/sagnik26/macdoc), a safe, local-first macOS CLI that explains why a Mac is full and slow.

```sh
brew tap sagnik26/macdoc
brew trust sagnik26/macdoc
brew install macdoc
```

Newer Homebrew asks you to trust a third-party tap once before it installs from it; `brew trust` does that.

The formula installs the release archive from GitHub after checking its sha256.

## Uninstall

```sh
brew uninstall macdoc
brew untap sagnik26/macdoc
```

This removes the program only. macdoc's data (scans, the audit log, settings and the quarantine) stays in
`~/Library/Application Support/macdoc/`. Before you delete that folder, run `macdoc quarantine list` and restore
anything you want back with `macdoc quarantine restore <Q-id>`. See [Uninstall](https://github.com/sagnik26/macdoc#uninstall) in the macdoc README.
