# shieldship-devsecops

## What's Inside

- app/main.py & app/requirements.txt — minimal Flask API exposing /health and /info (reports runtime uid and environment).

- Dockerfile — 2-stage python:3.12-slim build with cached dependency installation, non-root appuser (UID 1001), and built-in HEALTHCHECK (45.5 MB compressed / 188 MB on disk).

- docker-compose.yml — runs shieldship-api in production mode with a persistent named volume (shieldship_data) and an isolated custom bridge network (shieldship_net).

- .dockerignore — keeps the build context minimal (~6 kB) by excluding .git/ and local files.

- `.github/workflows/ci.yml` - GitHub Actions CI pipeline that builds the Docker image, scans for `HIGH`/`CRITICAL` CVEs with Trivy, and verifies the `/health` endpoint on port `5000`.

- docs/docker-cheatsheet.md — quick Docker CLI command reference.

- practice/docker-container-lab/ — Dockerfile, .dockerignore, and lab notes for containerizing an external Node.js sample app (without copying its source code).

## Project Structure

- Dockerfile and docker-compose.yml — Multi-stage non-root container build and local run setup.

- .github/workflows/ci.yml — GitHub Actions CI pipeline with Docker build, Trivy scan, and /health check.

- docs/ — Docker cheatsheet reference.

- practice/ — Hands-on container practice labs.


## How to Run:

- docker build -t shieldship-api:v1 . && docker run -d --name shieldship-test -p 5000:5000 shieldship-api:v1

- curl http://localhost:5000/health && curl http://localhost:5000/info

- docker compose up -d --build (and docker compose down to stop)

- CI runs automatically via GitHub Actions on every push or pull request to `main` (Docker build -> Trivy scan -> `/health` smoke test).

## Real Errors & Fixes:

- permission denied on /var/run/docker.sock — Ubuntu user was not in the docker group; fixed with sudo usermod -aG docker $USER && newgrp docker.

- docker: unknown command: docker compose & legacy builder warning — Ubuntu's docker.io package doesn't bundle Compose v2 or BuildKit by default; fixed by installing docker-compose-v2 and docker-buildx.

- Git push Repository not found — tried pushing before creating the remote shieldship-devsecops repo on GitHub; resolved by creating the empty public repo and pushing main first.

- GitHub Actions health check initially pointed to port `8000` while Flask/Gunicorn listens on `5000` -> checked `Dockerfile` and `app/main.py` with `grep`, updated `ci.yml` to port `5000`, and pushed a `fix(ci)` commit.

- Got `bash: .github/workflows/ci.yml: No such file or directory` when creating `feat/trivy-ci-scan` before merging PR #3 into `main` -> merged PR #3 first, pulled latest `main`, and synced the new branch.

- cp: cannot stat '.../Dockerfile': No such file or directory — Linux is case-sensitive and the file was saved as lowercase dockerfile; renamed it to standard Dockerfile when committing .

