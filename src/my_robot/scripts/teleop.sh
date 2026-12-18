#!/bin/bash

# Where Am I - Keyboard Teleoperation
# Run from a terminal with the ROS workspace sourced.

set -e

echo "Starting robot keyboard teleoperation..."
echo "i = forward"
echo "j = turn left"
echo "l = turn right"
echo "k = stop"
echo "Ctrl+C = exit"

exec rosrun teleop_twist_keyboard teleop_twist_keyboard.py \
    _speed:=0.30 \
    _turn:=0.60 \
    _repeat_rate:=10.0 \
    _key_timeout:=0.6 \
    cmd_vel:=/cmd_vel
