# pairs_uav_status

Terminal status display for the PAIRS multirotor-UAV autonomy stack. It renders a compact
ncurses dashboard in the flight terminal showing the live health of a running UAV — control
and estimation state, active tracker/controller, sensor and topic rates, battery, and
mission flags — so an operator can monitor the aircraft at a glance during real or simulated
flights. A companion acquisition node collects the underlying topic data that the display reads.

## Contents

- `pairs_uav_status` — ncurses status terminal that draws the live UAV dashboard
- `data_acquisition` — node that subscribes to UAV topics and gathers the status data
- Launch files: `status.launch`, `acquisition.launch`, `terminal.launch`
- tmux sessions under `tmux/` and `synchro_tmux/` for bringing the status terminal up alongside a flight

## Branches

- `ros1` — ROS 1 Noetic (catkin)
- `ros2` — ROS 2 Jazzy (ament_cmake)

## Install (ROS 1 Noetic)

```bash
sudo apt install ros-noetic-pairs-uav-status
```

## Usage

Launch the status terminal:

```bash
roslaunch pairs_uav_status status.launch
```

Or start the bundled tmux session:

```bash
cd synchro_tmux && ./start.sh
```

## License
BSD 3-Clause. Derived from the CTU-MRS `pairs_uav_status` package; the original
copyright is retained in [LICENSE](LICENSE).
