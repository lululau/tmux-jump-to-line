#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
source $CURRENT_DIR/scripts/utils.sh
tmux bind-key -N "Jump to pane location in copy mode" $(get_tmux_option "@jump-key" "j") run-shell -b "$CURRENT_DIR/scripts/tmux-jump-to-line.sh"
tmux bind-key -N "Jump to line start" $(get_tmux_option "@jump-to-line-key" "C-l") run-shell -b "$CURRENT_DIR/scripts/tmux-jump-to-line.sh --line-mode"
