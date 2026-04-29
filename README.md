# jjk

A minimal two-line zsh theme with inline [jujutsu (jj)](https://github.com/jj-vcs/jj) status and graceful git fallback.

![jjk screenshot](jjk_screenshot.png)

- Two-line layout: info on line 1, prompt char on line 2 — copy/paste of any command stays unambiguous.
- Inline change-id, commit-id, bookmark, ahead count, and diff stats inside jj repos.
- Falls back to inline git branch + dirty/ahead/behind outside jj repos.
- No powerline glyphs, no right-side prompt.
- Path condenses to `…/last-three` so the deepest directory is always fully visible.

## Requirements

- zsh 5.x
- [jj](https://github.com/jj-vcs/jj) (optional — git fallback works without it)
- [zsh-async](https://github.com/mafredri/zsh-async)
- [jj-zsh-prompt](https://github.com/pinpox/jj-zsh-prompt)
- A UTF-8 capable terminal (for `›` and `…`)

## Install

### oh-my-zsh

```sh
# 1. dependencies
git clone https://github.com/mafredri/zsh-async ~/.zsh/zsh-async
git clone https://github.com/pinpox/jj-zsh-prompt ~/.zsh/jj-zsh-prompt

# 2. the theme
git clone https://github.com/treyaspelund/jjk ~/.zsh/jjk
ln -s ~/.zsh/jjk/jjk.zsh-theme ~/.oh-my-zsh/custom/themes/jjk.zsh-theme
```

In `~/.zshrc`:

```sh
ZSH_THEME="jjk"

# Required: prevent jj-zsh-prompt from setting its own PROMPT.
export JJ_PROMPT_AUTO_SETUP=0

source ~/.zsh/zsh-async/async.zsh
source ~/.zsh/jj-zsh-prompt/jj-zsh-prompt.plugin.zsh

# Optional color overrides — must come AFTER the source line above.
# See "Customization" for why.
JJ_COLOR_CHANGE_ID="%F{cyan}"
JJ_COLOR_BOOKMARK="%F{green}"
```

Then `exec zsh`.

### zinit

```sh
zinit light mafredri/zsh-async
zinit light pinpox/jj-zsh-prompt
zinit light treyaspelund/jjk
```

```sh
export JJ_PROMPT_AUTO_SETUP=0
JJ_COLOR_CHANGE_ID="%F{cyan}"
JJ_COLOR_BOOKMARK="%F{green}"
```

## Customization

The theme uses standard zsh prompt color codes. Edit `jjk.zsh-theme` directly to taste — the segments are small and self-contained:

- `prompt_context` — `user@host`
- `prompt_dir` — path (`%(5~|…/%3~|%~)` controls condensation depth)
- `prompt_vcs` — delegates to `prompt_jj`
- `prompt_status` — error / root / background-job indicators
- `prompt_char` — `›` (or `#` as root)

### jj/git colors

Color overrides for the VCS segment go through `jj-zsh-prompt`'s `JJ_COLOR_*` variables. **They must be set after sourcing the plugin**, not before, due to a brace-matching bug in the upstream defaults that appends a stray `}` to any user-provided value (see [pinpox/jj-zsh-prompt#1](https://github.com/pinpox/jj-zsh-prompt/issues/1)). Workaround as shown in the install snippet above.

## License

MIT — see [LICENSE](LICENSE).
