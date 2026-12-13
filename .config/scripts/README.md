# .dotfiles/.config/scripts

Utility scripts.

---

### Dependencies

#### dict

Dictionary using `rofi` for definitions, synonyms and etymology, plus reverse lookup by meaning.

Requires `rofi` and `python3`. Copying uses `xclip`, `xsel` or `wl-copy`; notifications use `notify-send`.
Lookups use the free Dictionary API, Datamuse and Wiktionary, and are cached in `~/.cache/rofi-dict`.

```
rofi-dict                 # type a word
rofi-dict serendipity     # look one up directly
rofi-dict --reverse       # describe a meaning, get words
```

`Ctrl+Tab` switches between word and reverse lookup.

##### pomodoro

[timer](https://github.com/caarlos0/timer) for displaying the timer with progress bar

##### tmux-sessionizer

[fzf](https://github.com/junegunn/fzf)
[fd](https://github.com/sharkdp/fd)
[ripgrep](https://github.com/BurntSushi/ripgrep)
