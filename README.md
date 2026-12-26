# homebrew-tap

Personal Homebrew tap.

| Cask | App |
|---|---|
| `finderconvert` | [FinderConvert](https://github.com/turman17/FinderConvert): convert files from Finder's right-click menu |
| `markpeek` | [MarkPeek](https://github.com/turman17/MarkPeek): Markdown viewer and editor with themed Quick Look |
| `domovy` | [Domovy](https://github.com/turman17/Domovy): tidy up after AI coding agents (sessions, archives, disk) |

```bash
brew trust turman17/tap   # once; recent Homebrew asks you to trust third-party taps
brew install --cask turman17/tap/finderconvert
brew install --cask turman17/tap/markpeek
brew install --cask turman17/tap/domovy
```

| Formula | Tool |
|---|---|
| `druzhe` | [Druzhe](https://github.com/turman17/druzhe): AI browser agent for your own Chrome that asks before anything is sent |
| `zoshyt` | [Zoshyt](https://github.com/turman17/zoshyt): terminal pane that shows what your coding agent makes |

```bash
brew install turman17/tap/druzhe
brew install turman17/tap/zoshyt
```

After installing (thanks Apple), clear the quarantine flag once, since the apps aren't notarized:

```bash
xattr -dr com.apple.quarantine /Applications/FinderConvert.app
xattr -dr com.apple.quarantine /Applications/MarkPeek.app
xattr -dr com.apple.quarantine /Applications/Domovy.app
```
