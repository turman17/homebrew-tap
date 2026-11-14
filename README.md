# homebrew-tap

Personal Homebrew tap.

| Cask | App |
|---|---|
| `finderconvert` | [FinderConvert](https://github.com/turman17/FinderConvert): convert files from Finder's right-click menu |
| `markpeek` | [MarkPeek](https://github.com/turman17/MarkPeek): Markdown viewer and editor with themed Quick Look |

```bash
brew install --cask turman17/tap/finderconvert
brew install --cask turman17/tap/markpeek
```

After installing (thanks Apple), clear the quarantine flag once, since the apps aren't notarized:

```bash
xattr -dr com.apple.quarantine /Applications/FinderConvert.app
xattr -dr com.apple.quarantine /Applications/MarkPeek.app
```
