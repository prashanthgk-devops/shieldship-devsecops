# Docker Command Reference (Prashanth G K)

- `docker build -t shieldship-api:v1 .` — build image from Dockerfile
- `docker run -d -p 5000:5000 shieldship-api:v1` — run container in background
- `docker ps -a` — list running and stopped containers
- `docker compose up -d --build` — start stack with volumes and bridge network
- `docker compose down` — stop and remove compose containers
