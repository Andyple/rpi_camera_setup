# Raspberry Pi CCTV Wall

A lightweight solution for displaying a 2x2 grid of live RTSP camera feeds on a TV using a Raspberry Pi. This project utilizes `ffplay` for low-latency streaming and `systemd` for automated startup.


## 📋 Features
- **Quad-Stream Layout:** Automatically tiles four camera feeds into a 2x2 grid of a 1080p display.
- **Auto-Boot:** Systemd integration ensures the feeds launch as soon as the Pi powers on.
- **Hardware Accelerated:** Optimized for Raspberry Pi displays using X11.
- **Low Latency:** Uses TCP transport and minimized buffering for near real-time monitoring.

## 📁 Repository Structure
- `start_cameras.sh`: The core execution script that positions and launches the `ffplay` instances.
- `cameras.service`: The systemd unit file that manages the script as a background service.

## 🛠 Installation

### 1. Software
Ensure your system is updated and has `ffmpeg` installed:
```bash
sudo apt update
sudo apt install ffmpeg
```

### 2. Edit RTSP addresses
Edit the start_cameras.sh so that each "video_rtsp_ip" is replaced with your RTSP address

### 3. Moving start_cameras.sh
Move start_cameras.sh to /etc/systemd/system/ and reload the systemd daemon:
```bash
sudo cp start_camera.sh /etc/systemd/system/
sudo systemctl daemon-reload
```

### 4. Enable and start the service
```bash
sudo systemctl enable cameras.service
sudo systemctl start cameras.service
```
