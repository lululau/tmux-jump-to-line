[![Build Status](https://travis-ci.org/schasse/tmux-jump-to-line.svg?branch=master)](https://travis-ci.org/schasse/tmux-jump-to-line)

A fast way to jump wherever you want in your terminal without using the mouse. A plugin similar to [vimium](https://vimium.github.io/) and [easymotion](https://github.com/easymotion/vim-easymotion) but for tmux. tmux-jump-to-line is written in ruby and can easily be installed via tpm.

From now to then I think about how to improve my dev tools. Copy and pasting inside the terminal is something I do everyday, all the time. This is one of the most obvious things make more efficient. [tmux-yank](https://github.com/tmux-plugins/tmux-yank) improved the situation a lot. Though, it felt still annoying to get to the string I wanted to copy. Either I used to enter tmux copy mode and moved the cursor to the string or I used the mouse. I looked for a plugin such as easymotion for vim or ace jump for emacs, but I couldn't find one. So I decided to write my own tmux plugin.

## Requirements

* [tmux](https://github.com/tmux/tmux) >= 3.1
* [ruby](https://www.ruby-lang.org/) >= 2.3

## Installation via [TPM](https://github.com/tmux-plugins/tpm)

Add plugin to the list of TPM plugins in `~/.tmux.conf`:

```
set -g @plugin 'lululau/tmux-jump-to-line'
```
Hit <kbd>tmux-prefix</kbd> + <kbd>I</kbd> to fetch the plugin and source it. You should now be able to use the plugin.

## Manual Installation

Clone the repository:

```
git clone https://github.com/lululau/tmux-jump-to-line ~/.tmux-jump-to-line
```

Add the following to `.tmux.conf`:

```
run-shell ~/.tmux-jump-to-line/tmux-jump-to-line.tmux
```

Reload tmux:

```
tmux source-file ~/.tmux.conf
```

## Usage

* Press <kbd>tmux-prefix</kbd> + <kbd>C-l</kbd> (configurable) to show labels at the start of every line.
* Type the highlighted label to jump to that line's beginning.

tmux-jump-to-line can also be used in in any program and during copy mode.

You can customize the key binding in your `.tmux.conf`:

```
set -g @jump-to-line-key 'C-l'
```

You can also customize foreground and background color:
```
set -g @jump-bg-color '\e[0m\e[90m'
set -g @jump-fg-color '\e[1m\e[31m'
```

## Similar Projects

* [vimium](https://vimium.github.io/)
* [easymotion](https://github.com/easymotion/vim-easymotion)
* [ace-jump-mode](https://github.com/winterTTr/ace-jump-mode)

---

This repository (`lululau/tmux-jump-to-line`) is a fork of the original project by [schasse/tmux-jump-to-line](https://github.com/schasse/tmux-jump-to-line).
