# YoutubeDL-Material

This add-on runs the official YoutubeDL-Material Docker image in Home Assistant.
The source image supports `amd64` and `arm64` architectures (known as `amd64`
and `aarch64` in Home Assistant).

## Installation and access

Install and start the add-on from this repository. Open the interface using the
**Open Web UI** button or directly at:

`http://<home-assistant-local-ip-address>:8998/`

Port `8998` is mapped directly to the application port inside the container, so
you can access it from your local network independently of Home Assistant
ingress. You can change the host port in the add-on's network settings.

## Data

The add-on uses the built-in JSON database and does not require a separate
MongoDB instance. Settings and the database are stored in the add-on
configuration. Downloads and subscription files are stored in the shared
Home Assistant Media folder:

- `media/audio/`
- `media/video/`
- `media/subscriptions/`
- `media/users/`

## User accounts

Multi-user mode is enabled. Use the **Allow account registration** toggle on
the add-on's Configuration tab to allow or prevent new users from registering.
Restart the add-on after changing this setting. YoutubeDL-Material accounts are
separate from Home Assistant accounts. When registration is enabled, anyone who
can reach the interface can create an account, so keep the add-on restricted to
trusted networks.

## Image

The add-on is based on the official `tzahi12345/youtubedl-material:latest`
image and installs managed Python 3.11 so current yt-dlp versions work with the
upstream image. If architectures change or you have trouble pulling the image,
check its availability on Docker Hub for your platform.
