# Quick Start Guide

Use this guide if you have a pre-built SD card image from the releases page.

---

## Requirements

- Raspberry Pi Zero W
- SD card or USB drive (minimum **4 GB**)
- SD card reader
- [Raspberry Pi Imager](https://www.raspberrypi.com/software/)

---

## Steps

1. **Download** `pios.img` from the [Releases](../../releases) page
2. Open **Raspberry Pi Imager**
3. Under **Operating System**, select **Use custom image** and choose the downloaded `.img`
4. Under **Storage**, select your SD card or USB drive
5. Click **Next**
6. When asked to apply customisations, select **No** (settings are pre-baked)
7. Confirm with **Yes** to begin flashing

---

## First Boot

1. Insert the SD card into the Raspberry Pi
2. Connect to a power source (power bank recommended)
3. Wait approximately **60 seconds** for the Pi to boot and start the hotspot

---

## Connect

- Wi-Fi SSID: **`Personal Cloud`**
- Wi-Fi Password: **`pipipipi`**

---

## Access Services

| Service | URL | Username | Password |
|---|---|---|---|
| File Browser | http://pi.local:9003 | `admin` | `admin` |
| RaspAP Dashboard | http://pi.local | `admin` | `secret` |
| Password Manager | http://pi.local:9001 | `admin` | `admin` |
| SSH | `pi.local` | `cse056` | `cse056` |

> ⚠️ Change all default credentials after first login.

---

## Using the File Browser

1. Connect a USB drive to the Pi and wait **1 minute** for auto-mount
2. Navigate to http://pi.local:9003
3. Browse, download, upload, and stream files directly in your browser

> **Important:** Always unmount the USB before unplugging to avoid data corruption:
> ```bash
> sudo umount /usb
> ```

---

## Shutdown

```bash
sudo shutdown -h now
```
