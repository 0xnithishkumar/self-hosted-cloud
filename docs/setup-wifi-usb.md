# Setup Guide: USB Ethernet (Wi-Fi Hotspot via RaspAP)

This guide covers connecting to the Raspberry Pi Zero W over a USB data cable (USB Ethernet / RNDIS Gadget mode), before setting up the Wi-Fi hotspot via RaspAP.

**Requirements:** RaspAP, Docker, FileBrowser, Password Manager

---

## 1. Flash Raspberry Pi OS

1. Download [Raspberry Pi Imager](https://www.raspberrypi.com/software/)
2. Select **Raspberry Pi OS Lite** (for Pi Zero W)
3. In Advanced Settings, **enable SSH only** (no Wi-Fi needed at this stage)
4. Flash to SD card

---

## 2. Enable USB Ethernet (OTG) Mode

Before ejecting the SD card, edit two files in the `/boot` partition:

**`config.txt`** — add at the end of the file:
```
dtoverlay=dwc2
```

**`cmdline.txt`** — add immediately after `rootwait` (single space, same line):
```
modules-load=dwc2,g_ether
```

---

## 3. Connect Pi via USB

1. Connect a **MicroUSB data cable** to the USB port on the Pi (not the power port)
2. On Windows, check **View Network Connections** — the Pi should appear as a virtual Ethernet device

### Troubleshooting: Driver Issues

If the Pi appears as "USB Serial Device" (Unspecified) instead of a network adapter:

1. Go to **Hardware and Sound → Device and Printers**
2. Right-click the USB Serial Device → **Properties → Hardware → Driver → Update Driver**
3. Download the RNDIS driver: https://supportcommunity.zebra.com/s/article/000014464
4. Browse to the downloaded driver location and install
5. The device should now appear as **RNDIS Gadget**

**Install Bonjour** to resolve `pi.local`:
- Download from: https://support.apple.com/en-gb/106380

---

## 4. First SSH Connection

```bash
ping pi.local
ssh cse056@pi.local
# password: cse056
```

---

## 5. System Update

```bash
sudo su
apt-get update && apt-get upgrade -y
sudo apt install -y curl
```

---

## 6. Configure DNS

```bash
sudo nano /etc/resolv.conf
```

```
nameserver 8.8.8.8
nameserver 8.8.4.4
```

---

## 7. Install RaspAP

```bash
curl -sL https://install.raspap.com | bash
```

When prompted, enter: `y`, `y`, Enter, Enter, `y`

After installation:
- Open a browser and go to `http://pi.local`
- Login: **admin** / **secret**

---

## 8. Configure the Hotspot

In the RaspAP web UI:

1. **Hotspot → Basic**
   - Change SSID to: `Personal Cloud`
   - Save settings

2. **Hotspot → Security**
   - Choose: `WPA2`
   - Set password: `pipipipi`
   - Save settings

3. **Hotspot → Advanced**
   - Set country to: `India`
   - Save settings

4. **Hotspot → Basic** again
   - Start the hotspot
   - If the interface changes to `eth0`, switch it back to `wlan0` and save

---

## 9. Switch to Hotspot

```bash
sudo reboot
```

- Power the Pi from a **non-USB port** (power bank or wall adapter)
- Wait for the Pi to boot and the hotspot to activate
- Connect your laptop to **`Personal Cloud`** Wi-Fi for all subsequent steps

---

## 10. Install Docker

Navigate to the ARM packages:
```
https://download.docker.com/linux/raspbian/dists/bullseye/pool/stable/armhf/
```

Download and install:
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

## 11. Deploy FileBrowser

```bash
sudo docker pull filebrowser/filebrowser:v2-armv6

sudo docker run -d \
  --name=filebrowser \
  -v /:/srv \
  -e PUID=$(id -u) \
  -e PGID=$(id -g) \
  -p 9003:80 \
  filebrowser/filebrowser:v2-armv6

sudo docker ps
sudo docker update --restart=always <container_id>
```

---

## 12. Configure USB Auto-Mount

```bash
cd ~
mkdir -p runners logs
touch logs/autousb.log
```

Copy `scripts/runners/autousb.sh` from this repo to `~/runners/`, then:

```bash
sudo chmod +x ~/runners/autousb.sh
crontab -e
```

```cron
*/1 * * * * ./runners/autousb.sh
```

---

## 13. Deploy Password Manager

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
crontab -e
```

```cron
*/1 * * * * ./runners/run_password_manager.sh
```

---

## ✅ Done

All services should now be running. Connect to **Personal Cloud** and verify via browser.
