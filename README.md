![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/dariogriffo/sesh-debian/total)
![GitHub Downloads (all assets, latest release)](https://img.shields.io/github/downloads/dariogriffo/sesh-debian/latest/total)
![GitHub Release](https://img.shields.io/github/v/release/dariogriffo/sesh-debian)
![GitHub Release Date](https://img.shields.io/github/release-date/dariogriffo/sesh-debian)

<h1>
   <p align="center">
     <a href="https://github.com/joshmedeski/sesh"><img src="https://github.com/dariogriffo/sesh-debian/blob/main/sesh-logo.png" alt="sesh Logo" width="128" style="margin-right: 20px"></a>
     <a href="https://www.debian.org/"><img src="https://github.com/dariogriffo/sesh-debian/blob/main/debian-logo.png" alt="Debian Logo" width="104" style="margin-left: 20px"></a>
     <br>sesh for Debian
   </p>
</h1>
<p align="center">
 sesh creates, finds and switches between tmux sessions in one command, from running sessions, configured projects and the directories you use most.
</p>

# sesh for Debian

This repository contains build scripts to produce the _unofficial_ Debian packages
(.deb) for [sesh](https://github.com/joshmedeski/sesh/) hosted at [deb.griffo.io](https://deb.griffo.io)

Currently supported distros are:
- Debian Bookworm (v12), Trixie (v13), Forky (v14), Sid
- Ubuntu Jammy (22.04), Noble (24.04), Questing (25.10), Resolute (26.04), Stonking (26.10)

Supported architectures:
- amd64 (x86_64) - All distributions
- arm64 (aarch64) - All distributions
- i386 - Debian only (Ubuntu has no i386 release, and no i386 tmux)

These are the Linux architectures upstream publishes. There are no armhf,
armel, ppc64el, s390x or riscv64 packages.

> ℹ️ The package and the command are both **`sesh`**. Upstream's man page
> and bash, zsh and fish completions generated from the binary
> (`sesh completion <shell>`) are included.

sesh is a statically linked Go binary. It **depends on `tmux`** (from the
distribution, or the newer one on deb.griffo.io), and when it runs inside
[herdr](https://herdr.dev) or Rex it drives those instead. Everything else is
optional and only suggested:

- `zoxide` is **no longer needed**: since 2.39.0 sesh keeps its own frecency
  store (`$XDG_DATA_HOME/sesh/frecency.txt`) and imports your zoxide database
  on first run. Set `[frecency] list_command = "zoxide query --list --score"`
  to keep using zoxide's ranking. zoxide is also on deb.griffo.io.
- `fzf`, `gum` or `television` if you prefer them over the built-in
  `sesh picker` (fzf is also on deb.griffo.io; gum is in the archives from
  Debian Trixie and Ubuntu Questing on).
- `git` for `sesh clone` and `sesh worktree`; `wl-clipboard`, `xclip` or
  `xsel` for `sesh worktree connect --clipboard`.

Updates come through apt: sesh has no self-updater. `sesh --version` and
`sesh picker` ask GitHub at most once a day whether a newer release exists and,
if so, show a notice with a link to it; nothing is downloaded. The next release reaches the
mirror shortly after upstream publishes it. Set `SESH_NO_UPDATE_NOTIFIER=1` to
turn the check off.

Neither Debian nor Ubuntu packages sesh. The package name matches upstream's
own `.deb` (`sesh`), so an install of upstream's `.deb` upgrades in place.

This is an unofficial community project to provide a package that's easy to
install on Debian. If you're looking for the sesh source code, see
[sesh](https://github.com/joshmedeski/sesh/).

## Install/Update

📖 **Step-by-step install guide:** [Debian](https://deb.griffo.io/install-latest-sesh-in-debian.html) · [Ubuntu](https://deb.griffo.io/install-latest-sesh-in-ubuntu.html)

### The Debian way

> ⚠️ **apt access requires a yearly subscription**
> ([deb.griffo.io](https://deb.griffo.io)). To use this tool for free, download
> the .deb from the [Releases](https://github.com/dariogriffo/sesh-debian/releases) page
> and install it manually (see below).

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.griffo.io/EA0F721D231FDD3A0A17B9AC7808B4DD62C41256.asc | sudo gpg --dearmor --yes -o /etc/apt/keyrings/deb.griffo.io.gpg
echo "deb [signed-by=/etc/apt/keyrings/deb.griffo.io.gpg] https://deb.griffo.io/apt $(lsb_release -sc 2>/dev/null) main" | sudo tee /etc/apt/sources.list.d/deb.griffo.io.list
sudo apt update
sudo apt install -y sesh
```

### Manual Installation

1. Download the .deb package for your architecture from
   the [Releases](https://github.com/dariogriffo/sesh-debian/releases) page.
2. Install the downloaded .deb package.

```sh
sudo apt install ./<filename>.deb
```
## Updating

To update to a new version, just follow any of the installation methods above. There's no need to uninstall the old version; it will be updated correctly.

## Building

### Build for single architecture
```sh
./build.sh <sesh_version> <build_version> <architecture>
# Example: ./build.sh 2.39.0 1 arm64
```

### Build for all architectures
```sh
./build.sh <sesh_version> <build_version> all
# Example: ./build.sh 2.39.0 1 all
```

## Roadmap

- [x] Produce a .deb package on GitHub Releases
- [x] Set up a debian mirror for easier updates
- [x] Multi-architecture support (amd64, arm64, i386)

## Disclaimer

- This repo is not open for issues related to sesh. This repo is only for _unofficial_ Debian packaging.
