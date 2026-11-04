#!/usr/bin/env bash
# Pick a git worktree of the current pane's repo (fzf, run inside a tmux
# popup), then jump to the window already open on it, or open a new window
# split nvim | claude with BOTH panes rooted in the worktree, so the editor
# and the Claude session can't end up in different worktrees.
#
# Usage (from tmux): worktree-picker.sh <pane_current_path> <client_name> <session_name>
set -euo pipefail

pane_path=$1
client=$2
session=$3

if ! current=$(git -C "$pane_path" rev-parse --show-toplevel 2>/dev/null); then
  tmux display-message -c "$client" "Not a git repo: $pane_path"
  exit 0
fi

# porcelain records: "worktree <path>", "branch refs/heads/<b>" | "detached",
# optional "bare" / "prunable ...", then a blank line. Stale (prunable) and
# bare entries are skipped. The first record is always the main worktree.
# Output: current-marker \t main|wt \t branch \t path
entries=$(git -C "$pane_path" worktree list --porcelain | awk -v cur="$current" '
  function emit() {
    if (path != "" && !skip) printf "%s\t%s\t%s\t%s\n", (path == cur ? "*" : " "), (n == 0 ? "main" : "wt"), branch, path
    if (path != "") n++
    path = ""
  }
  /^worktree / { emit(); path = substr($0, 10); branch = ""; skip = 0 }
  /^branch /   { branch = substr($0, 8); sub("^refs/heads/", "", branch) }
  /^detached/  { branch = "(detached)" }
  /^(bare|prunable)/ { skip = 1 }
  END { emit() }
')

# Starts in "normal mode": j/k move, q quits. "/" frees j/k/q to be typed so
# the list can be fuzzy-filtered.
selected=$(printf '%s\n' "$entries" | fzf \
  --reverse --delimiter='\t' --with-nth=1,2,3,4 \
  --bind 'j:down,k:up,q:abort,/:unbind(j,k,q,/)+change-prompt(search> )' \
  --prompt='worktree> ' \
  --header='j/k move  / search  q quit   * = current pane  main = main checkout  wt = linked worktree') || exit 0

wt_path=$(printf '%s' "$selected" | cut -f4)
branch=$(printf '%s' "$selected" | cut -f3)
[ -d "$wt_path" ] || { tmux display-message -c "$client" "Missing: $wt_path"; exit 0; }

# Prefer windows this script created (tagged with @worktree); fall back to a
# window whose nvim runs in the worktree root (hand-made windows, or after
# tmux-resurrect, which drops user options). Matching any pane by path would
# wrongly claim a window that merely has a stray shell/claude pane there.
panes=$(tmux list-panes -a -F '#{window_id}	#{session_name}	#{@worktree}	#{pane_current_path}	#{pane_current_command}')
match=$(printf '%s\n' "$panes" | awk -F'\t' -v p="$wt_path" '$3 == p { print $1 "\t" $2; exit }')
[ -n "$match" ] || match=$(printf '%s\n' "$panes" | awk -F'\t' -v p="$wt_path" '$4 == p && $5 == "nvim" { print $1 "\t" $2; exit }')

if [ -n "$match" ]; then
  window_id=${match%%$'\t'*}
  if [ "$window_id" = "$(tmux display-message -p -c "$client" '#{window_id}')" ]; then
    tmux display-message -c "$client" "Already in window for $wt_path"
    exit 0
  fi
  tmux select-window -t "$window_id"
  tmux switch-client -c "$client" -t "${match#*$'\t'}"
  exit 0
fi

# Window name "<repo>/<branch>": several repos often sit on the same branch.
main_root=$(dirname "$(git -C "$wt_path" rev-parse --path-format=absolute --git-common-dir)")
name="$(basename "$main_root")/$branch"

read -r window_id nvim_pane < <(tmux new-window -P -F '#{window_id} #{pane_id}' \
  -t "$session:" -c "$wt_path" -n "$name")
tmux set-option -w -t "$window_id" @worktree "$wt_path"
claude_pane=$(tmux split-window -h -P -F '#{pane_id}' -t "$nvim_pane" -c "$wt_path")
# Typed into a shell (not run as the pane command) so the pane survives
# quitting nvim/claude and tmux-resurrect sees a normal shell.
tmux send-keys -t "$nvim_pane" nvim Enter
tmux send-keys -t "$claude_pane" claude Enter
tmux select-pane -t "$nvim_pane"
