# pairs_uav_status

Terminal status display for the PAIRS multirotor-UAV autonomy stack. It renders a compact
ncurses dashboard in the flight terminal showing the live health of a running UAV — control
and estimation state, active tracker/controller, sensor and topic rates, battery, and
mission flags — so an operator can monitor the aircraft at a glance during real or simulated
flights. A companion acquisition component collects the underlying topic data that the
display reads.

## Contents

- `PairsUavStatus_Status` — ncurses status terminal that draws the live UAV dashboard
- `PairsUavStatus_Acquisition` — composable node (`pairs_uav_status::Acquisition`) that gathers status data from UAV topics
- `PairsUavStatus_NcursesTest` — standalone ncurses rendering check
- Launch files: `acquisition.launch.py`, `ncurses_test.launch.py`
- `scripts/status.sh` — helper to start the status terminal with the right config

## Branches

- `ros1` — ROS 1 Noetic (catkin)
- `ros2` — ROS 2 Jazzy (ament_cmake)

## Install (ROS 2 Jazzy)

```bash
sudo apt install ros-jazzy-pairs-uav-status
```

## Usage

Start the status terminal:

```bash
ros2 run pairs_uav_status status.sh
```

Launch the data-acquisition node:

```bash
ros2 launch pairs_uav_status acquisition.launch.py
```

## License
BSD 3-Clause. Derived from the CTU-MRS `pairs_uav_status` package; the original
copyright is retained in [LICENSE](LICENSE).
