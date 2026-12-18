# Map My World

**Author:** Mohammad Albasis  
**Program:** Udacity Robotics Software Engineer Nanodegree  
**Project:** Map My World  
**Date:** December 2026

## RTAB-Map Database Download

The complete RTAB-Map database is available through GitHub Releases due to its large file size.

**[Download rtabmap.db (579 MB)](https://github.com/mohammadalbasis/Map-My-World-Udacity/releases/download/v1.0.0/rtabmap.db)**

[View GitHub Release](https://github.com/mohammadalbasis/Map-My-World-Udacity/releases/tag/v1.0.0)

### Instructions for the Reviewer

1. Download the database using the link above.
2. Create a `database` folder in the project root.
3. Place `rtabmap.db` inside the database folder.
4. Open it from the project root using the following command.

```bash
rtabmap-databaseViewer database/rtabmap.db
```

### Verified Mapping Results

| Metric | Result |
|---|---:|
| Recorded nodes | 1,206 |
| Global loop closures | 91 |
| Local spatial closures | 102 |
| Robot trajectory | 142.944 m |
| Map resolution | 0.05 m |
| Database integrity | Verified |

---

## 1. Project Overview

This project implements Simultaneous Localization and Mapping (SLAM)
using a custom mobile robot in a simulated Gazebo environment.

The robot uses an RGB-D camera, a 2D laser scanner and wheel odometry
to construct a 2D occupancy grid and a 3D OctoMap using RTAB-Map.

## 2. Project Objectives

- Integrate an RGB-D camera into a custom robot.
- Configure RTAB-Map for visual SLAM.
- Combine laser scans, depth measurements and odometry.
- Generate a 2D occupancy grid.
- Generate a 3D OctoMap.
- Detect at least three global loop closures.
- Evaluate the resulting map and trajectory.

## 3. Development Environment

| Component | Version |
|---|---|
| Operating system | Ubuntu 20.04 LTS |
| Host environment | Windows 11 / WSL2 |
| ROS | Noetic |
| Gazebo | Classic 11 |
| RTAB-Map | 0.21.13 |
| RViz | 1.14.26 |
| OpenCV | 4.2.0 |
| Python | Python 3 |
| Build system | Catkin |

## 4. Robot Architecture

The custom differential-drive robot includes:

- RGB-D camera
- Hokuyo laser scanner
- Differential-drive controller
- Wheel odometry
- URDF/Xacro robot description
- Gazebo sensor plugins
- ROS coordinate transformations

### Sensor Topics

| Topic | Purpose |
|---|---|
| /camera/rgb/image_raw | RGB camera images |
| /camera/depth/image_raw | Depth measurements |
| /camera/rgb/camera_info | Camera calibration |
| /scan | Laser measurements |
| /odom | Robot odometry |
| /cmd_vel | Motion commands |
| /rtabmap/grid_map | 2D occupancy grid |
| /rtabmap/cloud_map | 3D point cloud |
| /rtabmap/octomap_full | Full OctoMap |
| /rtabmap/info | SLAM statistics |

## 5. Simulation Environment

The custom Gazebo world contains connected corridors, colored
obstacles, interior walls and distinctive visual landmarks.

The original environment was enhanced with:

- 40 visual landmark panels
- 520 geometric pattern elements
- High-contrast black-and-white patterns

These visual elements were added without changing the existing
collision geometry.

The enhanced environment is the default simulation world.

## 6. RTAB-Map Configuration

| Parameter | Value |
|---|---|
| Robot frame | robot_footprint |
| Odometry frame | odom |
| Global frame | map |
| Detection rate | 1 Hz |
| Feature detector | ORB |
| Maximum features | 400 |
| Minimum visual inliers | 15 |
| Registration strategy | Visual |
| Force 3DoF | Enabled |
| Incremental memory | Enabled |
| RGB-D subscription | Enabled |
| Laser subscription | Enabled |
| Approximate synchronization | Enabled |
| Grid sensor | Laser and depth |
| 3D grid | Enabled |
| Grid resolution | 0.05 m |

## 7. Challenges and Solutions

### Insufficient Visual Features

The initial simulation environment contained large uniform surfaces
with limited visual detail.

The original mapping database contained 336 recorded nodes with an
average of 1.64 stored visual features per node. The maximum was eight,
while visual registration required at least 15 matching inliers.

No automatic global loop closures were recorded during the initial
mapping experiment.

### Experimental Approaches

Several approaches were evaluated:

1. Visual feature detection using ORB.
2. Offline ICP-based geometric registration.
3. Database reprocessing using GFTT and ORB.
4. Environment enhancement using distinctive visual landmarks.

Offline ICP generated 437 user-defined graph links. These were
evaluated separately from automatic global loop closures.

GFTT and ORB reprocessing did not produce automatic global closures
with the original environment.

### Final Solution

The simulation environment was enhanced with distinctive geometric
patterns to provide additional visual features.

An OpenCV camera test detected 317 ORB features in a sample frame.
Live RTAB-Map measurements also demonstrated improved feature detection.

The robot completed three exploration rounds while revisiting
previously observed locations from similar viewing directions.

This approach produced 91 unique global loop closure pairs in the
final saved database.

## 8. Final Mapping Results

| Metric | Result |
|---|---:|
| Recorded nodes | 1,206 |
| RGB images | 1,206 |
| Laser scans | 1,206 |
| Neighbor connections | 1,205 |
| Global loop closures | 91 |
| Local spatial closures | 102 |
| Trajectory length | 142.944 m |
| 2D map width | 192 pixels |
| 2D map height | 229 pixels |
| Map resolution | 0.05 m |
| Map dimensions | 9.60 x 11.45 m |
| OctoMap nodes | 138,626 |
| OctoMap type | ColorOcTree |
| Exploration rounds | 3 |
| Database size | Approximately 580 MB |
| SQLite integrity check | Passed |

The live monitoring script reported 94 unique loop closure pairs.
The final database contained 91 unique global loop closure pairs.
The saved database count is used as the confirmed result.

## 9. Project Structure

- src/my_robot/ — ROS package
- src/my_robot/launch/ — ROS launch files
- src/my_robot/urdf/ — Robot description and sensor plugins
- src/my_robot/models/ — Gazebo building models
- src/my_robot/worlds/ — Simulation environments
- src/my_robot/rviz/ — Visualization configurations
- src/my_robot/meshes/ — Robot mesh files
- src/my_robot/scripts/ — Helper scripts
- database/rtabmap.db — Final mapping database
- maps/ — Exported 2D and 3D maps
- screenshots/ — Original simulation and mapping evidence
- README.md — Project documentation

## 10. Dependencies

The following ROS packages and utilities are required for the
main mapping workflow:

- ROS Noetic Desktop Full
- gazebo_ros_pkgs
- robot_state_publisher
- xacro
- rtabmap_ros
- teleop_twist_keyboard
- map_server
- octomap_server
- RViz
- xterm
- Catkin

## 11. Build Instructions

Extract the submission archive and place the project directory
in the user's home directory.

```bash
cd ~/Map-My-World-Udacity
source /opt/ros/noetic/setup.bash
catkin_make
source devel/setup.bash
```

Source the ROS environment and workspace in each new terminal.

```bash
source /opt/ros/noetic/setup.bash
source ~/Map-My-World-Udacity/devel/setup.bash
```

## 12. Running the Simulation

### Terminal 1 — Launch Gazebo

```bash
roslaunch my_robot world.launch
```

This launches the enhanced building environment and custom robot.

### Terminal 2 — Keyboard Control

```bash
roslaunch my_robot teleop.launch
```

### Terminal 3 — Start Mapping

```bash
roslaunch my_robot mapping.launch database_path:=$HOME/rtabmap_new_session.db
```

Use a new database filename when starting a fresh mapping experiment.
The supplied final database should remain unchanged.

### Terminal 4 — Start RViz

```bash
rviz -d $(rospack find my_robot)/rviz/mapping.rviz
```

### Terminal 5 — Monitor Loop Closures

```bash
rostopic echo /rtabmap/info/loopClosureId
```

A positive loop closure ID indicates a detected global loop closure
for that update.

## 13. Robot Controls

| Key | Action |
|---|---|
| i | Move forward |
| , | Move backward |
| j | Rotate left |
| l | Rotate right |
| u | Forward left |
| o | Forward right |
| k | Stop |

The mapping experiments used a linear velocity of 0.15 m/s and
an angular velocity of 0.3 rad/s.

Slow movement and repeated observations helped improve mapping
coverage and visual place recognition.

## 14. Inspecting the Final Database

The final mapping results can be inspected without repeating the
simulation.

```bash
source /opt/ros/noetic/setup.bash
rtabmap-databaseViewer ~/Map-My-World-Udacity/database/rtabmap.db
```

Accept the stored database parameters when prompted.

Enable Graph View and Constraints View to inspect:

- Occupancy grid
- Robot trajectory
- Visual correspondences
- Global loop closures
- Spatial constraints
- Graph optimization results

An example global loop closure connects nodes 502 and 776.
These observations were recorded approximately 284 seconds apart.

## 15. Exported Maps

| File | Description |
|---|---|
| map_my_world_final.pgm | 2D occupancy grid image |
| map_my_world_final.yaml | Portable map configuration |
| map_my_world_final.ot | Full colored 3D OctoMap |

The YAML configuration uses a relative image path.

### Load the saved 2D map

With a ROS master running:

```bash
rosrun map_server map_server ~/Map-My-World-Udacity/maps/map_my_world_final.yaml
```

## 16. Screenshots

### Enhanced Gazebo Environment

![Enhanced Gazebo environment](screenshots/01_Enhanced_Gazebo.png)

### Final Mapping Views

![Final mapping view A](screenshots/02_Final_Mapping_View_A.png)

![Final mapping view B](screenshots/03_Final_Mapping_View_B.png)

### Visual Loop Closure

![Visual feature matching](screenshots/04_Visual_Loop_Closure.png)

### Graph and Constraints

![Optimized graph and constraints](screenshots/05_Graph_and_Constraints.png)

## 17. Database Validation

The final database passed the SQLite integrity check.

SHA-256 checksum:

```text
043757985e2fd6a85324a986bb214b0dd6405f4ec7d6b531eb3f854321dd4eaa
```

The submission database was verified against the original mapping
database using SHA-256 checksums.

## 18. Conclusion

The project successfully generated a 2D occupancy grid and a
colored 3D OctoMap using a custom mobile robot.

The introduction of distinctive visual landmarks substantially
improved place recognition and enabled 91 stored automatic global
loop closures.

The results demonstrate the importance of environmental visual
features, sensor integration, graph optimization and systematic
testing in robotic SLAM applications.

Some point-cloud gaps remain around partially observed surfaces.
Future improvements could include additional viewpoints and more
detailed environmental textures.

