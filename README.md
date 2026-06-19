# Build Niri on Debian 13 inside Docker

To build Niri inside a container, use Docker and run the following commands inside this repository:

```bash
docker compose up --build
```

After that you will find the .deb package in the folder deb. Install it with:

```bash
sudo apt install ./deb/niri_x.y.z_amd64.deb
```

