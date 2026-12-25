# salutgeek/tap

A personal [Homebrew](https://brew.sh) tap for macOS apps that are not in the official [homebrew/cask](https://github.com/Homebrew/homebrew-cask) repository yet.

## Casks

The tap currently holds one cask.

| Cask | App | Description |
|---|---|---|
| [`zed-dev`](#zed-dev) | [Zed Dev](https://github.com/salutgeek/zed) | Unofficial build of the Zed editor with easier-to-read agent chats |

`rscode` moved to the official repository: install it with `brew install --cask rscode`. Installs from this tap move over on `brew update`.

## Zed Dev

An unofficial build of the [Zed](https://zed.dev) editor from my fork, [salutgeek/zed](https://github.com/salutgeek/zed). It makes long agent chats easier to read: steps fold together, your question stays pinned at the top, and links show their address. The [fork's README](https://github.com/salutgeek/zed#readme) lists the settings. Requires macOS 12 Monterey or later on Apple silicon.

### Install

```sh
brew install --cask salutgeek/tap/zed-dev
```

This installs `Zed Dev.app` into `/Applications`, next to the official Zed if you have it, and adds a `zed-dev` command to your PATH. To open the current folder from a terminal:

```sh
zed-dev .
```

### First launch

Zed Dev is not signed by an Apple developer account, so macOS blocks it the first time. Try to open it once, then go to **System Settings → Privacy & Security** and click **Open Anyway**. macOS may ask again after an upgrade.

### Upgrade

```sh
brew upgrade --cask zed-dev
```

New builds are published by hand, with no fixed schedule, and reach this tap when the cask is updated. The app does not update itself.

### Uninstall

```sh
brew uninstall --cask zed-dev
```

Zed Dev shares its settings and extensions with the official Zed, so they are kept, even with `--zap`. That option only removes Zed Dev's own data, such as its open windows and caches.

### Notes

- Not made or supported by Zed Industries, so please do not report problems with this build to Zed.

## Maintainers

### Updating a cask

Automatic updates are paused: the [Bump casks](.github/workflows/bump-casks.yml) workflow has no active schedule and only runs when started by hand. To resume them, uncomment the `schedule` and `push` triggers in that file. For each cask in `Casks/` it checks upstream with `brew livecheck`, and when there is a newer release it updates `version` and `sha256`, audits the cask and pushes a commit such as `zed-dev 2026.12.28`. Users then get it with `brew upgrade`.

To run it, open the **Actions** tab, pick **Bump casks** and click **Run workflow** (click **Enable workflow** first if it is disabled). A failed run means a bump could not be made or audited, and the cask stays on its previous version. A common cause is an upstream tag whose release files are not uploaded yet; run it again later.

When the schedule is active, GitHub disables scheduled workflows in a public repository after 60 days without activity in it, for example when upstream publishes no release for that long. Bumps then stop. To turn it back on, open the **Actions** tab, pick **Bump casks** and click **Enable workflow**.

To bump by hand instead, run these from the tap Homebrew cloned. Check the newest version:

```sh
cd "$(brew --repo salutgeek/tap)" && git pull
```

```sh
brew livecheck --cask salutgeek/tap/zed-dev
```

Bump the cask and commit, replacing `<new-version>`:

```sh
brew bump-cask-pr --no-audit --write-only --commit --version <new-version> salutgeek/tap/zed-dev
```

Audit it, then push:

```sh
brew audit --cask --online salutgeek/tap/zed-dev && git push
```

`--no-audit` makes `bump-cask-pr` only commit, so the audit can run as its own step. Leave out `--new`: it adds checks that apply only to casks submitted to the official homebrew/cask repository.

### When a cask is renamed

Rename `Casks/<old>.rb` to `Casks/<new>.rb` and add `"<old>": "<new>"` to `cask_renames.json`. Homebrew then resolves the old name and moves existing installs over on `brew upgrade`.

### When a cask is accepted into homebrew/cask

1. Remove it from `Casks/`.
2. Add it to `tap_migrations.json`, for example `{ "rscode": "homebrew/cask" }`. Homebrew then moves existing installs over to the official cask.

### Adding a cask

Add `Casks/<name>.rb`, a row in the [Casks](#casks) table, and a section like [Zed Dev](#zed-dev) with copy-paste commands.
