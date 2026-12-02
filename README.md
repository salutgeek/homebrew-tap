# salutgeek/tap

A personal [Homebrew](https://brew.sh) tap for macOS apps that are not in the official [homebrew/cask](https://github.com/Homebrew/homebrew-cask) repository yet.

## Casks

The tap currently holds one cask.

| Cask | App | Description |
|---|---|---|
| [`vsrustium`](#vsrustium) | [VSRustium](https://github.com/rokartur/vsrustium) | VS Code, rebuilt in Rust |

## VSRustium

VS Code, rebuilt in Rust, from [rokartur/vsrustium](https://github.com/rokartur/vsrustium). Requires macOS 13 Ventura or later, on Apple silicon or Intel.

> [!NOTE]
> **Why a tap?** Homebrew's official repository only accepts apps whose GitHub repo is at least 30 days old. VSRustium's repo was created on 2026-11-25, so it can be submitted from **2026-12-25**. Until it is accepted, install it from this tap. After that, installs from here move over to the official cask automatically. Details: [Moving to homebrew/cask](#moving-to-homebrewcask).

### Install

```sh
brew install --cask salutgeek/tap/vsrustium
```

This installs `VSRustium.app` into `/Applications` and adds a `vsrustium` command to your PATH. To open the current folder from a terminal:

```sh
vsrustium .
```

### Open it with `code` (optional)

The cask names the command `vsrustium` so that it does not clash with VS Code's `code`. To have `code` open VSRustium instead, follow the case that matches your Mac.

#### If VS Code is not installed

Check that no other `code` command exists. This should print `code not found`:

```sh
which -a code
```

Then link `code` to VSRustium:

```sh
ln -s "$(brew --prefix)/bin/vsrustium" "$(brew --prefix)/bin/code"
```

#### If VS Code is installed

Check whether Homebrew installed it. This lists VS Code's files if it did, and prints `Error: Cask 'visual-studio-code' is not installed.` if it did not:

```sh
brew list --cask visual-studio-code
```

**Installed with Homebrew.** Homebrew owns `$(brew --prefix)/bin/code`, so it cannot be replaced with a link. Use a shell alias instead, which takes effect in new terminal windows:

```sh
echo 'alias code=vsrustium' >> ~/.zshrc
```

To undo it, delete the `alias code=vsrustium` line from `~/.zshrc`.

**Installed another way**, such as from the VS Code website. First remove VS Code's `code` command: open VS Code, press <kbd>Cmd</kbd>+<kbd>Shift</kbd>+<kbd>P</kbd> and run **Shell Command: Uninstall 'code' command from PATH**. Check that no other `code` command is left. This should print `code not found`:

```sh
which -a code
```

Then link `code` to VSRustium:

```sh
ln -s "$(brew --prefix)/bin/vsrustium" "$(brew --prefix)/bin/code"
```

#### Removing the link

The link keeps working after `brew upgrade`. After `brew uninstall --cask vsrustium` it is left broken, and `code` then fails with "no such file or directory". `brew cleanup` removes broken links and also runs on its own every 30 days or so. To remove it right away:

```sh
brew cleanup --prune-prefix
```

Or remove only this link:

```sh
rm "$(brew --prefix)/bin/code"
```

### Upgrade

```sh
brew upgrade --cask vsrustium
```

### Uninstall

Remove the app and keep your settings and extensions:

```sh
brew uninstall --cask vsrustium
```

Remove the app together with its settings, extensions and caches:

```sh
brew uninstall --zap --cask vsrustium
```

### Notes

- Tracks the upstream `-insider` releases. Upstream has no stable release yet, so every version here is a pre-release build. New upstream releases reach this tap within about 6 hours.
- Upstream signs and notarizes the app, so it opens without Gatekeeper warnings.
- This tap only packages the release builds that [rokartur/vsrustium](https://github.com/rokartur/vsrustium) publishes and is not affiliated with that project. Report app bugs upstream.

### Moving to homebrew/cask

The plan is to submit `vsrustium` to the official homebrew/cask repository, so that it installs with `brew install --cask vsrustium` and no tap. Two conditions are still open:

- **Upstream repo age.** The official repository requires the app's GitHub repo to be at least 30 days old. `rokartur/vsrustium` was created on 2026-11-25, so the earliest submission date is **2026-12-25**.
- **A stable release.** Upstream publishes only `-insider` pre-releases so far, and the official repository does not accept pre-release versions.

It already meets the other requirements: notability (well over 75 GitHub stars), and an app signed with a Developer ID and notarized by Apple.

Once it is accepted, existing installs from this tap move over to the official cask automatically.

## Maintainers

### Updating a cask

Updates are automatic. The [Bump casks](.github/workflows/bump-casks.yml) workflow runs every 6 hours. For each cask in `Casks/` it checks upstream with `brew livecheck`, and when there is a newer release it updates `version` and `sha256`, audits the cask and pushes a commit such as `vsrustium 1.149.0-insider`. Users then get it with `brew upgrade`.

To run it right away, open the **Actions** tab, pick **Bump casks** and click **Run workflow**. A failed run means a bump could not be made or audited, and the cask stays on its previous version. A common cause is an upstream tag whose release files are not uploaded yet; the next run retries.

GitHub disables scheduled workflows in a public repository after 60 days without activity in it, for example when upstream publishes no release for that long. Bumps then stop. To turn it back on, open the **Actions** tab, pick **Bump casks** and click **Enable workflow**.

To bump by hand instead, run these from the tap Homebrew cloned. Check the newest version:

```sh
cd "$(brew --repo salutgeek/tap)" && git pull
```

```sh
brew livecheck --cask salutgeek/tap/vsrustium
```

Bump the cask and commit, replacing `<new-version>`:

```sh
brew bump-cask-pr --no-audit --write-only --commit --version <new-version> salutgeek/tap/vsrustium
```

Audit it, then push:

```sh
brew audit --cask --online --except github_prerelease_version salutgeek/tap/vsrustium && git push
```

Why `--no-audit` and `--except github_prerelease_version`: Homebrew's audit rejects GitHub pre-releases, and every upstream VSRustium release is a pre-release. `brew audit --new` also reports that the upstream repo is under 30 days old. Both rules apply only to casks submitted to the official homebrew/cask repository.

### When a cask is accepted into homebrew/cask

1. Remove it from `Casks/`.
2. Add it to `tap_migrations.json`, for example `{ "vsrustium": "homebrew/cask" }`. Homebrew then moves existing installs over to the official cask.

### Adding a cask

Add `Casks/<name>.rb`, a row in the [Casks](#casks) table, and a section like [VSRustium](#vsrustium) with copy-paste commands.
