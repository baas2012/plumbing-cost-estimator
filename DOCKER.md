# Running the estimate app in Docker

The app is a single static HTML file, so it needs no database or volume.

## Build and run locally

```sh
docker build -t baas-plumbing-estimate:1.0.0 .
docker run -d --name plumbing-estimate --restart unless-stopped -p 4499:80 baas-plumbing-estimate:1.0.0
```

Open `http://localhost:4499/`.

Or with Compose:

```sh
docker compose up -d --build
```

## Use it on another machine / Umbrel

Push the image to a registry you can access from that machine:

```sh
docker tag baas-plumbing-estimate:1.0.0 YOURUSER/baas-plumbing-estimate:1.0.0
docker push YOURUSER/baas-plumbing-estimate:1.0.0
```

Then on the other machine:

```sh
docker pull YOURUSER/baas-plumbing-estimate:1.0.0
docker run -d --name plumbing-estimate --restart unless-stopped -p 4499:80 YOURUSER/baas-plumbing-estimate:1.0.0
```

Or edit `docker-compose.yml` and change `build: .` to `image: YOURUSER/baas-plumbing-estimate:1.0.0`.

## Cloudflare Tunnel

Point the tunnel route at the port the container publishes:

- Service: `http://localhost:4499` if the container is published on the same machine the tunnel can reach.
- If the tunnel container can’t reach the host via `localhost`, use the host’s internal address/LAN IP or the correct container hostname/port.

Data is stored in the browser’s `localStorage`, so it is per browser/device. No Docker volume is needed for app data.