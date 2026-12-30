# Homebrew tap for TheGuard

[TheGuard](https://github.com/michaeljabbour/theguard) shows what's using your computer and who's watching, and makes AI agents take turns. Free, for macOS 14 or later.

```sh
brew install --cask michaeljabbour/tap/theguard
```

**Updates.** TheGuard updates itself when you choose **Install and restart**. `brew upgrade` works too, and leaves it alone if it's already newer.

**Already have it?** If TheGuard is in Applications and is the current version, add `--adopt` to hand it to Homebrew. If you built it from source, it's in the Applications folder inside your home folder. Quit that one and remove it first, so you don't have two.

**Remove it.** Disconnect any AI agents in TheGuard's settings, then:

```sh
brew uninstall --cask theguard          # keeps your settings and history
brew uninstall --zap --cask theguard    # moves those to the Trash too
```

## How it stays current

Once a day, `.github/workflows/cask.yml` looks for a new release. It installs, opens and removes the new version on a Mac, and only then changes the cask. To do it right after a release:

```sh
gh workflow run cask.yml --repo michaeljabbour/homebrew-tap
```

GitHub stops daily runs in a repository with no changes for 60 days. The command above still works, and **Enable workflow** on the Actions page brings the daily run back.
