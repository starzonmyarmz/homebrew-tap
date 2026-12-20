# homebrew-tap

Homebrew tap

## Roxel

```sh
brew install --cask starzonmyarmz/tap/roxel   # the Roxel app (macOS)
brew install starzonmyarmz/tap/rox            # the rox command-line tool
```

## Hogs

```sh
brew install --cask starzonmyarmz/tap/hogs
```

## Tendril

```sh
brew install --cask starzonmyarmz/tap/tendril
```

## Patina

The polysynth as a standalone Mac app, no DAW needed. The plugin is under
[Audio plugins](#audio-plugins).

```sh
brew install --cask starzonmyarmz/tap/patina-app
```

## Audio plugins

VST3 and CLAP plugins, installed into `~/Library/Audio/Plug-Ins` with the
quarantine flag cleared, so your DAW loads them:

```sh
brew install --cask starzonmyarmz/tap/altitude    # stacked octaves
brew install --cask starzonmyarmz/tap/ghosted     # double-tracking ghosts
brew install --cask starzonmyarmz/tap/hahaha      # stutter and beat repeat
brew install --cask starzonmyarmz/tap/halfwit     # octave-divider bass layer
brew install --cask starzonmyarmz/tap/hatchet     # hardcore fuzz
brew install --cask starzonmyarmz/tap/patina      # polysynth
brew install --cask starzonmyarmz/tap/shrieker    # guitar feedback
brew install --cask starzonmyarmz/tap/sputnik     # synth fuzz
brew install --cask starzonmyarmz/tap/ventricle   # metal vocal screams
```

To install them all, trust the tap, then install `audio-plugins`.
Homebrew trusts only the cask a command names, and `audio-plugins`
installs the others as dependencies:

```sh
brew trust --tap starzonmyarmz/tap
brew install --cask starzonmyarmz/tap/audio-plugins
```

`audio-plugins` installs nothing itself. Uninstalling it leaves the
plugins, so uninstall them by name.

## How the tap updates

The formulas and casks listed in [`projects`](projects) are generated. Edit
their templates in each project, not here. `Casks/audio-plugins.rb` is
written here by hand: add a plugin to its `depends_on` after the plugin's
first release, once the plugin's own cask exists.

The [Update](.github/workflows/update.yml) workflow runs `scripts/update` every
hour, and whenever you start it with
`gh workflow run update.yml -R starzonmyarmz/homebrew-tap`. For each line of
`projects`, the script:

1. finds the project's latest release,
2. reads the template from the project's default branch,
3. replaces `@VERSION@` with the release's version (the tag without its `v`),
4. replaces each `@SHA256:<file>@` with that file's checksum from the release's
   `SHA256SUMS` asset,
5. commits the file as `chore(<name>): update to X.Y.Z` if it changed.

`@VERSION@` is replaced first, so a versioned file name works:
`@SHA256:hogs-@VERSION@.zip@`. A template with no `@SHA256:…@`, such as a
formula that builds from a git tag, needs no `SHA256SUMS`.

The workflow uses its own `GITHUB_TOKEN`, so projects need no token to publish
here. A project's update fails, and leaves its file alone, when the release has
no `SHA256SUMS`, lacks a file the template names, or the template has a
placeholder the script doesn't know.

To add a project, add a line to `projects`. If its template has checksums,
give the project's release a `SHA256SUMS` asset.

GitHub turns off scheduled workflows after 60 days without activity in the
repository. `/pk-release` turns it back on and starts it after each release.
