# salutgeek/tap

A personal [Homebrew](https://brew.sh) tap for macOS apps that are not in the official [homebrew/cask](https://github.com/Homebrew/homebrew-cask) repository yet.

## Casks

The tap currently holds two casks.

| Cask | App | Description |
|---|---|---|
| [`rscode`](#rscode) | [RSCode](https://rscode.app) | Visual Studio Code, rebuilt in Rust |
| [`zed-dev`](#zed-dev) | [Zed Dev](https://github.com/salutgeek/zed) | Unofficial build of the Zed editor with easier-to-read agent chats |

## RSCode

Visual Studio Code, rebuilt in Rust, from [rokartur/rscode](https://github.com/rokartur/rscode) (formerly VSRustium). Requires macOS 13 Ventura or later, on Apple silicon or Intel.

> [!NOTE]
> **Why a tap?** Homebrew's official repository only accepts apps whose GitHub repo is at least 30 days old. RSCode's repo was created on 2026-11-25, so it can be submitted from **2026-12-25**. Until it is accepted, install it from this tap. After that, installs from here move over to the official cask automatically. Details: [Moving to homebrew/cask](#moving-to-homebrewcask).

### Install

```sh
brew install --cask salutgeek/tap/rscode
```

This installs `RSCode.app` into `/Applications` and adds an `rscode` command to your PATH. To open the current folder from a terminal:

```sh
rscode .
```

### Open it with `code` (optional)

The cask names the command `rscode` so that it does not clash with VS Code's `code`. To have `code` open RSCode instead, follow the case that matches your Mac.

#### If VS Code is not installed

Check that no other `code` command exists. This should print `code not found`:

```sh
which -a code
```

Then link `code` to RSCode:

```sh
ln -s "$(brew --prefix)/bin/rscode" "$(brew --prefix)/bin/code"
```

#### If VS Code is installed

Check whether Homebrew installed it. This lists VS Code's files if it did, and prints `Error: Cask 'visual-studio-code' is not installed.` if it did not:

```sh
brew list --cask visual-studio-code
```

**Installed with Homebrew.** Homebrew owns `$(brew --prefix)/bin/code`, so it cannot be replaced with a link. Use a shell alias instead, which takes effect in new terminal windows:

```sh
echo 'alias code=rscode' >> ~/.zshrc
```

To undo it, delete the `alias code=rscode` line from `~/.zshrc`.

**Installed another way**, such as from the VS Code website. First remove VS Code's `code` command: open VS Code, press <kbd>Cmd</kbd>+<kbd>Shift</kbd>+<kbd>P</kbd> and run **Shell Command: Uninstall 'code' command from PATH**. Check that no other `code` command is left. This should print `code not found`:

```sh
which -a code
```

Then link `code` to RSCode:

```sh
ln -s "$(brew --prefix)/bin/rscode" "$(brew --prefix)/bin/code"
```

#### Removing the link

The link keeps working after `brew upgrade`. After `brew uninstall --cask rscode` it is left broken, and `code` then fails with "no such file or directory". `brew cleanup` removes broken links and also runs on its own every 30 days or so. To remove it right away:

```sh
brew cleanup --prune-prefix
```

Or remove only this link:

```sh
rm "$(brew --prefix)/bin/code"
```

### Upgrade

```sh
brew upgrade --cask rscode
```

If you installed it under its old name, `vsrustium`, `brew upgrade` moves it to `rscode` and replaces `VSRustium.app` with `RSCode.app`. The command changes from `vsrustium` to `rscode`, so update any `code` link or alias you made. RSCode keeps its settings and extensions in `~/.rscode` and `~/Library/Application Support/RSCode`, separate from VSRustium's `~/.vsrustium`, so copy your extensions over if you want them.

### Uninstall

Remove the app and keep your settings and extensions:

```sh
brew uninstall --cask rscode
```

Remove the app together with its settings, extensions and caches:

```sh
brew uninstall --zap --cask rscode
```

### Notes

- Tracks the upstream stable releases that ship macOS builds; pre-releases and Windows-only releases are skipped. New upstream releases reach this tap within about 6 hours.
- Upstream signs and notarizes the app, so it opens without Gatekeeper warnings.
- This tap only packages the release builds that [rokartur/rscode](https://github.com/rokartur/rscode) publishes and is not affiliated with that project. Report app bugs upstream.

### Moving to homebrew/cask

The plan is to submit `rscode` to the official homebrew/cask repository, so that it installs with `brew install --cask rscode` and no tap. One condition is still open:

- **Upstream repo age.** The official repository requires the app's GitHub repo to be at least 30 days old. `rokartur/rscode` was created on 2026-11-25, so the earliest submission date is **2026-12-25**.

It already meets the other requirements: stable releases, notability (well over 75 GitHub stars), and an app signed with a Developer ID and notarized by Apple.

Once it is accepted, existing installs from this tap move over to the official cask automatically.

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

New builds are published on Mondays when there is new code, and reach this tap within about 6 hours. The app does not update itself.

### Uninstall

```sh
brew uninstall --cask zed-dev
```

Zed Dev shares its settings and extensions with the official Zed, so they are kept, even with `--zap`. That option only removes Zed Dev's own data, such as its open windows and caches.

### Notes

- Not made or supported by Zed Industries, so please do not report problems with this build to Zed.

## Maintainers

### Updating a cask

Updates are automatic. The [Bump casks](.github/workflows/bump-casks.yml) workflow runs every 6 hours. For each cask in `Casks/` it checks upstream with `brew livecheck`, and when there is a newer release it updates `version` and `sha256`, audits the cask and pushes a commit such as `rscode 1.152.0.1`. Users then get it with `brew upgrade`.

To run it right away, open the **Actions** tab, pick **Bump casks** and click **Run workflow**. A failed run means a bump could not be made or audited, and the cask stays on its previous version. A common cause is an upstream tag whose release files are not uploaded yet; the next run retries.

GitHub disables scheduled workflows in a public repository after 60 days without activity in it, for example when upstream publishes no release for that long. Bumps then stop. To turn it back on, open the **Actions** tab, pick **Bump casks** and click **Enable workflow**.

To bump by hand instead, run these from the tap Homebrew cloned. Check the newest version:

```sh
cd "$(brew --repo salutgeek/tap)" && git pull
```

```sh
brew livecheck --cask salutgeek/tap/rscode
```

Bump the cask and commit, replacing `<new-version>`:

```sh
brew bump-cask-pr --no-audit --write-only --commit --version <new-version> salutgeek/tap/rscode
```

Audit it, then push:

```sh
brew audit --cask --online salutgeek/tap/rscode && git push
```

`--no-audit` makes `bump-cask-pr` only commit, so the audit can run as its own step. Leave out `--new`: it also reports that the upstream repo is under 30 days old, a rule that applies only to casks submitted to the official homebrew/cask repository.

### When a cask is renamed

Rename `Casks/<old>.rb` to `Casks/<new>.rb` and add `"<old>": "<new>"` to `cask_renames.json`. Homebrew then resolves the old name and moves existing installs over on `brew upgrade`.

### When a cask is accepted into homebrew/cask

1. Remove it from `Casks/`.
2. Add it to `tap_migrations.json`, for example `{ "rscode": "homebrew/cask" }`. Homebrew then moves existing installs over to the official cask.

### Adding a cask

Add `Casks/<name>.rb`, a row in the [Casks](#casks) table, and a section like [RSCode](#rscode) with copy-paste commands.
