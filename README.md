# shieldship-devsecops

Hardened containerized Python/Flask service (`shieldship-api`) demonstrating DevSecOps Docker best practices: multi-stage builds, layer caching, non-root runtime execution, named volumes, and custom bridge networking.

## What's Inside
- `app/main.py` & `app/requirements.txt` — minimal Flask API exposing `/health` and `/info` (reports runtime `uid` and environment).
- `Dockerfile` — 2-stage `python:3.12-slim` build with cached dependency installation, non-root `appuser` (UID `1001`), and built-in `HEALTHCHECK` (45.5 MB compressed / 188 MB on disk).
- `docker-compose.yml` — runs `shieldship-api` in `production` mode with a persistent named volume (`shieldship_data`) and an isolated custom bridge network (`shieldship_net`).
- `.dockerignore` — keeps the build context minimal (~6 kB) by excluding `.git/` and local files.

## How to Run
- **Docker CLI:** `docker build -t shieldship-api:v1 . && docker run -d --name shieldship-test -p 5000:5000 shieldship-api:v1`
- **Docker Compose:** `docker compose up -d --build` (stop with `docker compose down`)
- **Verify non-root runtime:** `curl http://localhost:5000/info` (confirm `"running_uid": 1001`)

## Real Errors & Postmortems
- **`permission denied` on `/var/run/docker.sock`:** Ubuntu user was not in the `docker` group. Fixed with `sudo usermod -aG docker $USER && newgrp docker`.
- **`docker: unknown command: docker compose` & legacy builder warning:** Ubuntu's `docker.io` package doesn't bundle Compose v2 or BuildKit by default. Fixed by installing `docker-compose-v2` and `docker-buildx`.
- **Git push `Repository not found`:** Pushed before creating the remote repo on GitHub; resolved by creating the empty public `shieldship-devsecops` repo and pushing `main` first.
