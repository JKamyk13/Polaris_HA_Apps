# Polaris Home Assistant Apps

Home Assistant add-on repository maintained by JKamyk13.

## Add-ons

- **FDM Monster** — FDM Monster 2.1.0 configured to use its built-in SQLite database (no MongoDB service required).

## Installation

1. In Home Assistant, open **Settings → Add-ons → Add-on Store**.
2. Open the menu and choose **Repositories**.
3. Add `https://github.com/JKamyk13/Polaris_HA_Apps`.
4. Install **FDM Monster** from the repository.

The add-on exposes its web interface on port 4000. Use **Open Web UI** in Home Assistant to open the app directly. This is an external web UI link, not Home Assistant Ingress. SQLite data and media are stored in the add-on's persistent configuration directory.

## Legal

- [License](LICENSE)
- [Third-party notices](NOTICE.md)