# shieldship-devsecops

## What's Inside

- app/main.py & app/requirements.txt — minimal Flask API exposing /health and /info (reports runtime uid and environment).

- Dockerfile — 2-stage python:3.12-slim build with cached dependency installation, non-root appuser (UID 1001), and built-in HEALTHCHECK (45.5 MB compressed / 188 MB on disk).

- docker-compose.yml — runs shieldship-api in production mode with a persistent named volume (shieldship_data) and an isolated custom bridge network (shieldship_net).

- .dockerignore — keeps the build context minimal (~6 kB) by excluding .git/ and local files.

## How to Run:

- docker build -t shieldship-api:v1 . && docker run -d --name shieldship-test -p 5000:5000 shieldship-api:v1

- curl http://localhost:5000/health && curl http://localhost:5000/info

- docker compose up -d --build (and docker compose down to stop)

## Real Errors & Fixes:

- permission denied on /var/run/docker.sock — Ubuntu user was not in the docker group; fixed with sudo usermod -aG docker $USER && newgrp docker.

- docker: unknown command: docker compose & legacy builder warning — Ubuntu's docker.io package doesn't bundle Compose v2 or BuildKit by default; fixed by installing docker-compose-v2 and docker-buildx.

- Git push Repository not found — tried pushing before creating the remote shieldship-devsecops repo on GitHub; resolved by creating the empty public repo and pushing main first.
