# .dotfiles/.config/scripts

Utility scripts.

---

### Dependencies

#### dict

Dictionary using `rofi` for definitions, synonyms and etymology, plus reverse lookup by meaning.

Copying uses `xclip`, `xsel` or `wl-copy`; notifications use `notify-send`.
Lookups use the [Free Dictionary API](https://dictionaryapi.dev/), [Datamuse](https://www.datamuse.com/api/) and [Wiktionary](https://en.wiktionary.org/api/), and are cached in `~/.cache/rofi-dict`.

Usage from the terminal:

```sh
rofi-dict                 # type a word
rofi-dict serendipity     # look one word directly
rofi-dict --reverse       # describe a meaning, get word suggestions
```

Usage inside `rofi`:

- `Ctrl+Tab`: switch between word and reverse lookup

#### pomodoro

Pomodoro timer in the terminal.

- [timer](https://github.com/caarlos0/timer) for displaying the timer with progress bar

#### tmux-sessionizer

Select project using fzf and create new tmux session for this project.

- [fzf](https://github.com/junegunn/fzf)
- [fd](https://github.com/sharkdp/fd)
- [ripgrep](https://github.com/BurntSushi/ripgrep)
