# haxOS Conky for antiX 26

A modular desktop layout for antiX 26 Linux featuring multiple Conky panels:
- Digital clock and date
- Live weather and forecast
- Monthly calendar with current day highlight
- News headlines feed
- System statistics (CPU, memory, storage, temperature, network activity)
- Running processes, network connections, and system logs

## Dependencies

Install the necessary utilities via apt:

```bash
sudo apt update
sudo apt install conky-all curl iproute2 speedtest-cli x11-xserver-utils iw
```

## Installation

1. Copy the haxOS directory into your user's Conky configuration folder:

   ```bash
   mkdir -p ~/.config/conky/haxos
   cp -r ./* ~/.config/conky/haxos/
   ```

2. Make sure all helper scripts are executable:

   ```bash
   chmod +x ~/.config/conky/haxos/*.sh ~/.config/conky/haxos/*.pl
   ```

3. Configure your location:
   - Edit `~/.config/conky/haxos/weather.sh` and update `CITY` with your city name or latitude,longitude coordinates.
   - Optionally edit `~/.config/conky/haxos/tomorrow.sh` to adjust latitude, longitude, and timezone.

## Starting Conky

To launch all panels manually:

```bash
~/.config/conky/haxos/start.sh
```

To stop or reload the panels at any time:

```bash
~/.config/conky/haxos/restart-conky.sh
```

## Autostart with IceWM

To launch haxOS automatically when logging into antiX IceWM:

1. Open `~/.icewm/startup` in a text editor:

   ```bash
   nano ~/.icewm/startup
   ```

2. Add this command to the file:

   ```bash
   ~/.config/conky/haxos/start.sh &
   ```

3. Ensure the startup file has execute permissions:

   ```bash
   chmod +x ~/.icewm/startup
   ```

## Notes and Customization

- **Wi-Fi Interface:** If your wireless network interface differs from `wlan0`, check your active interface name with `ip link` and update `right.conf` accordingly.
- **Resolution & Positioning:** Each panel's position can be customized by editing the `gap_x`, `gap_y`, and `alignment` settings in its corresponding `.conf` file.
