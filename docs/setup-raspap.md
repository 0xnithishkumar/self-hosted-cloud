# Setup Guide: RaspAP (via Existing Wi-Fi)

This guide covers setting up the Self-Hosted Cloud when the Pi can connect to an existing Wi-Fi network first. RaspAP is then used to configure the outward-facing hotspot.

**Requirements:** Docker, FileBrowser, Password Manager

---

## 1. Flash Raspberry Pi OS

1. Download and install [Raspberry Pi Imager](https://www.raspberrypi.com/software/)
2. Select **Raspberry Pi OS Lite** (for Pi Zero W)
3. In the **Advanced Settings**:
   - Enable SSH
   - Set Wi-Fi credentials (SSID + password)
4. Flash to your SD card

Alternatively, manually create `wpa_supplicant.conf` in the `/boot` partition:

```conf
country=IN
ctrl_interface=DIR=/var/run/wpa_supplicant GROUP=netdev
update_config=1

network={
    scan_ssid=1
    ssid="your_wifi_name"
    psk="your_password"
}
```

---

## 2. First SSH Connection

```bash
ping pi.local
ssh cse056@pi.local
# password: cse056
```

---

## 3. Disable Wi-Fi Power Saving

```bash
sudo iw wlan0 set power_save off
```

Add persistent config to `/etc/network/interfaces`:

```bash
sudo nano /etc/network/interfaces
```

```
auto wlan0
iface wlan0 inet dhcp
    wpa-conf /etc/wpa_supplicant/wpa_supplicant.conf
    wireless-power off
```

---

## 4. System Update

```bash
sudo su
apt-get update && apt-get upgrade -y
sudo apt install -y curl
```

---

## 5. Configure DNS

```bash
sudo nano /etc/resolv.conf
```

```
nameserver 8.8.8.8
nameserver 8.8.4.4
```

---

## 6. Install Docker

Navigate to the ARM packages:
```
https://download.docker.com/linux/raspbian/dists/bullseye/pool/stable/armhf/
```

Download and install the following packages:
- `containerd.io_<version>_armhf.deb`
- `docker-ce_<version>_armhf.deb`
- `docker-ce-cli_<version>_armhf.deb`
- `docker-buildx-plugin_<version>_armhf.deb`
- `docker-compose-plugin_<version>_armhf.deb`

```bash
sudo dpkg -i ./containerd.io_<version>_armhf.deb \
  ./docker-ce_<version>_armhf.deb \
  ./docker-ce-cli_<version>_armhf.deb \
  ./docker-buildx-plugin_<version>_armhf.deb \
  ./docker-compose-plugin_<version>_armhf.deb
```

---

## 7. Deploy FileBrowser

```bash
sudo docker pull filebrowser/filebrowser:v2-armv6

sudo docker run -d \
  --name=filebrowser \
  -v /:/srv \
  -e PUID=$(id -u) \
  -e PGID=$(id -g) \
  -p 9003:80 \
  filebrowser/filebrowser:v2-armv6

# Get container ID and set auto-restart
sudo docker ps
sudo docker update --restart=always <container_id>
```

---

## 8. Configure USB Auto-Mount

```bash
cd ~
mkdir -p runners logs
touch logs/autousb.log
```

Copy `scripts/runners/autousb.sh` from this repo to `~/runners/`, then:

```bash
sudo chmod +x ~/runners/autousb.sh
```

Add to crontab:

```bash
crontab -e
```

```cron
*/1 * * * * ./runners/autousb.sh
```

---

## 9. Deploy Password Manager

```bash
tar -xvf passman_fixed.tar.gz
cd passman/src
python manage.py runserver 0.0.0.0:9001   # test run
```

### Auto-start on Boot

```bash
touch ~/logs/passman.log
```

Copy `scripts/runners/run_password_manager.sh` from this repo to `~/runners/`, then:

```bash
sudo chmod +x ~/runners/run_password_manager.sh
```

Add to crontab:

```bash
crontab -e
```

```cron
*/1 * * * * ./runners/run_password_manager.sh
```

---

## ✅ Done

Reboot and connect to the **Personal Cloud** hotspot to verify all services are running.

```bash
sudo reboot
```
