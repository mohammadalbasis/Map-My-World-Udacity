cmake_minimum_required(VERSION 3.0.2)
project(my_robot)

find_package(catkin REQUIRED)

catkin_package()

# Install robot resources and navigation configurations
install(DIRECTORY
  config
  launch
  maps
  meshes
  models
  rviz
  urdf
  worlds
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}
  PATTERN "*.backup" EXCLUDE
  PATTERN "*.before_integration" EXCLUDE
  PATTERN "*:Zone.Identifier" EXCLUDE
  PATTERN "amcl_test.launch" EXCLUDE
)

# Install keyboard teleoperation script
install(PROGRAMS
  scripts/teleop.sh
  DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)
