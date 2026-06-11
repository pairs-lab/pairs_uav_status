#!/bin/bash
# Plain-tmux session script (one window per section below; panes are split and
# their commands typed via send-keys). Edit the send-keys lines to change what
# runs in each pane; ./kill.sh stops everything.

SESSION_NAME=experiment_terminal

# absolute path to this script's directory; every pane starts here
SCRIPT=$(readlink -f "$0")
SCRIPTPATH=$(dirname "$SCRIPT")

# commands executed first in every pane
PRE_WINDOW='export ROS_MASTER_URI=http://localhost:11311; export ROS_IP=127.0.0.1; export UAV_NAME=laptop'
SETUP="cd $SCRIPTPATH; $PRE_WINDOW"

if [ -n "$TMUX" ]; then
  echo "Already inside tmux, detach first."
  exit 1
fi

if tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
  echo "Session $SESSION_NAME already exists; attach with 'tmux a -t $SESSION_NAME' or stop it with ./kill.sh."
  exit 1
fi

# ---------------- window: roscore ----------------
read W_roscore P <<< "$(tmux -f "$SCRIPTPATH/tmux.conf" new-session -d -s "$SESSION_NAME" -n "roscore" -x 250 -y 50 -P -F '#{window_id} #{pane_id}')"
tmux send-keys -t "$P" "$SETUP; "'roscore' Enter
tmux select-layout -t "$W_roscore" tiled
tmux set-window-option -t "$W_roscore" synchronize-panes on

# ---------------- window: nimbro ----------------
read W_nimbro P <<< "$(tmux new-window -t "$SESSION_NAME" -n "nimbro" -P -F '#{window_id} #{pane_id}')"
tmux send-keys -t "$P" "$SETUP; "'waitForRos; roslaunch pairs_uav_general nimbro.launch custom_config:=./custom_configs/nimbro.yaml custom_config_uav_names:=./custom_configs/uav_names.yaml' Enter
tmux select-layout -t "$W_nimbro" tiled
tmux set-window-option -t "$W_nimbro" synchronize-panes on

# ---------------- window: status ----------------
read W_status P <<< "$(tmux new-window -t "$SESSION_NAME" -n "status" -P -F '#{window_id} #{pane_id}')"
tmux send-keys -t "$P" "$SETUP; "'waitForRos; export UAV_NAME=uav6; roslaunch pairs_uav_status terminal.launch' Enter
P=$(tmux split-window -t "$W_status" -P -F '#{pane_id}')
tmux select-layout -t "$W_status" tiled
tmux send-keys -t "$P" "$SETUP; "'waitForRos; export UAV_NAME=uav7; roslaunch pairs_uav_status terminal.launch' Enter
P=$(tmux split-window -t "$W_status" -P -F '#{pane_id}')
tmux select-layout -t "$W_status" tiled
tmux send-keys -t "$P" "$SETUP; "'waitForRos; export UAV_NAME=uav8; roslaunch pairs_uav_status terminal.launch' Enter
P=$(tmux split-window -t "$W_status" -P -F '#{pane_id}')
tmux select-layout -t "$W_status" tiled
tmux send-keys -t "$P" "$SETUP; "'waitForRos; export UAV_NAME=uav9; roslaunch pairs_uav_status terminal.launch' Enter
P=$(tmux split-window -t "$W_status" -P -F '#{pane_id}')
tmux select-layout -t "$W_status" tiled
tmux send-keys -t "$P" "$SETUP; "'waitForRos; export UAV_NAME=uav10; roslaunch pairs_uav_status terminal.launch' Enter
P=$(tmux split-window -t "$W_status" -P -F '#{pane_id}')
tmux select-layout -t "$W_status" tiled
tmux send-keys -t "$P" "$SETUP; "'waitForRos; export UAV_NAME=uav11; roslaunch pairs_uav_status terminal.launch' Enter
P=$(tmux split-window -t "$W_status" -P -F '#{pane_id}')
tmux select-layout -t "$W_status" tiled
tmux send-keys -t "$P" "$SETUP; "'waitForRos; export UAV_NAME=uav12; roslaunch pairs_uav_status terminal.launch' Enter
tmux select-layout -t "$W_status" tiled
tmux set-window-option -t "$W_status" synchronize-panes on

# ---------------- window: multi_lander ----------------
read W_multi_lander P <<< "$(tmux new-window -t "$SESSION_NAME" -n "multi_lander" -P -F '#{window_id} #{pane_id}')"
tmux send-keys -t "$P" "$SETUP; "'history -s rosservice call /laptop/multi_lander/land_all' Enter
P=$(tmux split-window -t "$W_multi_lander" -P -F '#{pane_id}')
tmux select-layout -t "$W_multi_lander" even-vertical
tmux send-keys -t "$P" "$SETUP; "'history -s rosservice call /laptop/multi_lander/land_one' Enter
P=$(tmux split-window -t "$W_multi_lander" -P -F '#{pane_id}')
tmux select-layout -t "$W_multi_lander" even-vertical
tmux send-keys -t "$P" "$SETUP; "'waitForRos; roslaunch multi_lander multi_lander.launch' Enter
tmux select-layout -t "$W_multi_lander" even-vertical

# ---------------- window: kill (press enter inside to stop the session) ----------------
read W_kill P <<< "$(tmux new-window -t "$SESSION_NAME" -n "kill" -P -F '#{window_id} #{pane_id}')"
tmux send-keys -t "$P" "$SCRIPTPATH/kill.sh"

tmux select-window -t "$W_status"
tmux -2 attach-session -t "$SESSION_NAME"
