# FileBrowser

FileBrowser provides a web-based GUI for browsing, uploading, downloading, and streaming files stored on the Raspberry Pi or any connected USB drive.

- **Docker image:** `filebrowser/filebrowser:v2-armv6`
- **Access:** http://pi.local:9003
- **Default credentials:** `admin` / `admin`

---

## Running the Container

```bash
sudo docker run -d \
  --name=filebrowser \
  -v /:/srv \
  -e PUID=$(id -u) \
  -e PGID=$(id -g) \
  -p 9003:80 \
  filebrowser/filebrowser:v2-armv6
```

### Enable Auto-restart

```bash
sudo docker ps                            # note the container ID
sudo docker update --restart=always <container_id>
```

---

## Accessing USB Storage

USB drives are auto-mounted to `/usb` by the `autousb.sh` cron script (see `scripts/runners/`).

Once mounted, the `/usb` directory will appear inside FileBrowser under the root `/` view.

---

## Notes

- The entire Pi filesystem is mounted as the FileBrowser root (`-v /:/srv`). Restrict this in production by mounting only the target directory (e.g., `-v /usb:/srv`).
- Change the default password at first login via the FileBrowser settings panel.
