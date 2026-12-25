# chenruidong/homebrew-tap

Homebrew tap for:
- **[Liv](https://github.com/chenruidong/liv)** — **L**inked **I**nteractive **V**isuals (local-first HTML presentations & browser editor)
- **[ptr](https://github.com/chenruidong/ptr)** — **P**hone **T**o **R**emote, pronounced *pointer* (optional smartphone laser pointer, notes controller & WebSocket relay for Liv and any HTML slide deck)
- **[Two Of Coins Studio](https://github.com/chenruidong/two-of-coins-studio)** — local macOS podcast editor with bilingual Whisper transcription (Apple silicon, macOS 14+)
- **[MacViewer Helper](https://github.com/chenruidong/ios-tools)** — lightweight macOS companion for MacViewer iOS (window focus, live Accessibility text reader, and direct Tailnet PTY terminal)
- **[Notepad](https://github.com/chenruidong/ios-tools/tree/main/notepad)** — instant local-first macOS scratchpad with CloudKit iCloud sync across Mac, iPhone, and iPad (universal, macOS 14+)
- **[Phantastic](https://github.com/chenruidong/phantastic-reader)** — book reader for people with aphantasia that draws what the words describe (universal, macOS 15+)

## Install

```bash
brew install chenruidong/tap/liv
liv --version
liv install-app
```

Optional phone remote & relay CLI:

```bash
brew install chenruidong/tap/ptr
ptr --version
ptr init --backup https://slides-remote.<you>.workers.dev
ptr deploy --secret
ptr setup
```

Two Of Coins Studio (macOS app cask):

```bash
brew tap chenruidong/tap
brew trust chenruidong/tap
brew install --cask chenruidong/tap/two-of-coins-studio
```

MacViewer Helper (companion for MacViewer iOS):

```bash
brew install chenruidong/tap/macviewer-helper
macviewer-helper
```

Notepad (macOS app cask):

```bash
brew install --cask chenruidong/tap/notepad
```

Phantastic (macOS app cask):

```bash
brew install --cask chenruidong/tap/phantastic
```
