# Docker Container Lab (External Node.js App)

## Source App
- Application source code (`src/`, `package.json`, `spec/`) is intentionally **not copied** into this repository.
- This folder stores only the Docker containerization files I wrote and tested for learning Docker image builds and container runs.

## What's Inside
- `Dockerfile` — containerizes the Node.js practice app.
- `.dockerignore` — excludes `node_modules` and `.git` from the Docker build context.

## How to Run:
- Clone the sample Node.js app, place `Dockerfile` and `.dockerignore` in its root folder, then build and run the container with `docker build` and `docker run -p <host-port>:<container-port>`.

## Real Errors & Fixes:
- `cp: cannot stat '.../Dockerfile': No such file or directory` — Linux is case-sensitive; the file was saved as lowercase `dockerfile`, so renamed it to standard `Dockerfile` when committing.
