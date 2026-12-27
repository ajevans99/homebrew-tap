# Homebrew tap

Install these Mac apps with [Homebrew](https://brew.sh):

| App | Command | Needs |
|---|---|---|
| [Bracket](https://ajevans.dev/bracket/): view, edit, and check JSON | `brew install --cask ajevans99/tap/bracket` | macOS 27, Apple silicon |
| [Orchard](https://ajevans.dev/orchard/): name, color, and find windows | `brew install --cask ajevans99/tap/orchard` | macOS 14 or later |
| [Podcast Transfer](https://ajevans.dev/podcast-transfer/): copy podcast episodes to any device | `brew install --cask ajevans99/tap/podcast-transfer` | macOS 14 or later |
| [Tablet](https://ajevans.dev/tablet/): browse and query SQLite databases | `brew install --cask ajevans99/tap/tablet` | macOS 27, Apple silicon |

Orchard’s cask also installs the `orchard` command-line tool.

To update an app, run `brew upgrade --cask` with its name, such as `brew upgrade --cask orchard`.

If you already have the app from a download, add `--force` to replace that copy. Your settings stay.

## How casks stay up to date

[`update.yml`](.github/workflows/update.yml) looks for new GitHub releases every hour. When there’s one,
it installs the app on a clean Mac, checks that it’s signed, notarized, and the right version, and then
updates the cask. Drafts and prereleases don’t count. To update sooner, run it from **Actions > Update
casks > Run workflow**.

To add an app, add its cask to `Casks`. Its URL has to be a file in a GitHub release, with
`#{version}` in place of the version. Nothing changes in the app’s own repository.
