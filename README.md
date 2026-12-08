# chenruidong/homebrew-tap

Homebrew tap for:
- **[Liv](https://github.com/chenruidong/liv)** — **L**inked **I**nteractive **V**isuals (local-first HTML presentations & browser editor)
- **[ptr](https://github.com/chenruidong/slides-remote)** — **P**hone **T**o **R**emote, pronounced *pointer* (optional smartphone laser pointer, notes controller & WebSocket relay for Liv and any HTML slide deck)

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
