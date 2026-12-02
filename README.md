# haeward/tap

Personal Homebrew Tap for macOS casks.

## Casks

| Cask | App | Policy |
| --- | --- | --- |
| `mygo-music` | [MyGo Music](https://github.com/egoist/mygo-music) | Latest release (ARM64 / Intel) |
| `animeko` | [Animeko](https://github.com/open-ani/animeko) | Latest release (ARM64 / Intel) |
| `cleanshot@4` | [CleanShot X](https://cleanshot.com/) | Pinned to v4 (`4.8.11`, Universal) |
| `screen-studio@3` | [Screen Studio](https://screen.studio/) | Pinned to v3 (`3.7.5-4595`, ARM64 / Intel) |

## Usage

```sh
brew tap haeward/tap
brew trust --tap haeward/tap
brew install --cask haeward/tap/<cask>
```

Or with a `Brewfile`:

```ruby
tap "haeward/tap"

cask "haeward/tap/mygo-music"
cask "haeward/tap/animeko"
cask "haeward/tap/cleanshot@4"
cask "haeward/tap/screen-studio@3"
```

## Notes

- Pinned casks (`cleanshot@4`, `screen-studio@3`) conflict with the official `cleanshot` and `screen-studio` casks. Disable in-app auto-updates to stay on the pinned major version.
- Use `brew upgrade --cask --greedy` to update `mygo-music` and `animeko` via Homebrew.
