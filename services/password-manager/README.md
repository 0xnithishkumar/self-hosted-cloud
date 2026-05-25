# Password Manager

A lightweight, locally-hosted password manager built with Django. Runs entirely on the Raspberry Pi with no internet dependency.

- **Access:** http://pi.local:9001
- **Default credentials:** `admin` / `admin`
- **Django admin panel:** http://pi.local:9001/admin
- **Registration:** http://pi.local:9001/register

---

## Installation

```bash
tar -xvf passman_fixed.tar.gz
cd passman/src
python manage.py runserver 0.0.0.0:9001
```

---

## Auto-start on Boot

The `run_password_manager.sh` cron script (see `scripts/runners/`) checks every minute whether the server is already running on port 9001. If not, it starts it automatically.

```cron
*/1 * * * * /home/cse056/runners/run_password_manager.sh
```

---

## Features

- View, add, and delete stored passwords
- Admin panel for user and data management
- User registration support
- Fully offline — no cloud sync

---

## Security Notes

- Change the default `admin` password immediately after first login via `/admin`
- The password manager is accessible only within the Pi's Wi-Fi hotspot range
- No data leaves the device
