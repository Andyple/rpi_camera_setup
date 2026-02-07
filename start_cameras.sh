#!/bin/bash

# Replace each video_rtsp_ip with your rtsp IP of your camera feed

echo "Launching Camera 1 (Top-Left)..."
SDL_VIDEODRIVER=x11 ffplay -v error -rtsp_transport tcp -i "video_rtsp_ip" -noborder -x 960 -y 540 -left 0 -top 0 &

sleep 2

echo "Launching Camera 2 (Top-Right)..."
SDL_VIDEODRIVER=x11 ffplay -v error -rtsp_transport tcp -i "video_rtsp_ip" -noborder -x 960 -y 540 -left 960 -top 0 &

sleep 2

echo "Launching Camera 3 (Bottom-Left)..."
SDL_VIDEODRIVER=x11 ffplay -v error -rtsp_transport tcp -i "video_rtsp_ip" -noborder -x 960 -y 540 -left 0 -top 540 &

sleep 2

echo "Launching Camera 4 (Bottom-Right)..."
SDL_VIDEODRIVER=x11 ffplay -v error -rtsp_transport tcp -i "video_rtsp_ip" -noborder -x 960 -y 540 -left 960 -top 540 &

echo "All camera streams launched. Script will now wait."
wait
