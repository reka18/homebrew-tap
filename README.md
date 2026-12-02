# reka18's Homebrew tap

[Homebrew](https://brew.sh) formulae for reka18's projects, on macOS and
Linux. Each installs prebuilt binaries from the project's GitHub releases.

```sh
brew install reka18/tap/<formula>
```

## Formulae

| Formula | What it is | Install |
|---|---|---|
| [aule](https://github.com/reka18/aule) | Keeps self-hosted GitHub Actions runners ready on machines you own | `brew install reka18/tap/aule` |
| [codesmith](https://github.com/reka18/codesmith) | Terminal coding agent, fully local and careful with your machine | `brew install reka18/tap/codesmith` |
| [tailbus](https://github.com/reka18/tailbus) | Direct messages between AI agents on a tailnet, queued until they're read | `brew install reka18/tap/tailbus` |
| [tailhop](https://github.com/reka18/tailhop) | Pick a machine on your tailnets and ssh into it, with preflight checks | `brew install reka18/tap/tailhop` |

Each is a separate formula under `Formula/`. Installing or upgrading one
doesn't affect the others. Upgrade with `brew upgrade <formula>`, or
`brew upgrade` for everything.

After installing:

- **aule:** run `sudo "$(brew --prefix)/opt/aule/bin/aule" init` to set up
  the machine, add a pool and start it. After each upgrade, run
  `sudo "$(brew --prefix)/opt/aule/bin/aule" init --repair`.
- **tailbus:** run `tailbus setup all` to start its background service and
  install the Claude Code plugin. After each upgrade, run
  `tailbus service install`.
- **tailhop:** to reach tailnets other than the one the Tailscale app is
  signed in to, also `brew install tailscale` for its standalone
  `tailscaled`.

## How the formulae are made

Every release is built and signed on the maintainer's own Macs. No CI system
builds a release or holds a signing key.

- the macOS binaries are signed with a Developer ID and notarized by Apple;
- the Linux binaries are static (musl), so they run on any distribution;
- each release's `SHA256SUMS` is signed with that project's own
  [minisign](https://jedisct1.github.io/minisign/) key.

Each project's release script copies the sha256 values from the signed
`SHA256SUMS` into its formula here and pushes the formula as a signed
commit, one commit per release (`tailbus 0.2.4`, `tailhop 0.1.0`, and so
on). Homebrew checks every download against those values. Each project's
`RELEASING.md` says how its releases are made, and how to check a
release's signature yourself.

Don't edit a formula here by hand: change its template in the project's
repository (`packaging/homebrew/`), and the next release renders it.
