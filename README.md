# 🐳 Dockerized Web Server

A production-ready web server built with **Python Flask**, **Nginx**, and **Docker** — deployed on Ubuntu Linux.

![CI](https://github.com/YOUR_USERNAME/docker-web-server/actions/workflows/ci.yml/badge.svg)
![Docker](https://img.shields.io/badge/Docker-ready-blue?logo=docker)
![Python](https://img.shields.io/badge/Python-3.12-blue?logo=python)
![Nginx](https://img.shields.io/badge/Nginx-reverse--proxy-green?logo=nginx)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

---

## 🏗️ Architecture

```
Client → Nginx (port 80) → Flask/Gunicorn (port 5000)
              ↑                      ↑
         Docker container      Docker container
              └──────────────────────┘
                  docker-compose network
```

---

## ✨ Features

- **Multi-stage Dockerfile** — lean production image, no dev bloat
- **Nginx reverse proxy** — handles routing, headers, and gzip compression
- **Gunicorn WSGI server** — production-grade Python server (2 workers)
- **Docker Compose** — single command to spin up the full stack
- **Shell script automation** — `deploy.sh` handles build, port mapping, and container restarts
- **GitHub Actions CI/CD** — auto-builds and smoke-tests on every push to `main`
- **Health checks** — Docker-native health monitoring on the Flask container
- **Non-root container** — security best practice, runs as `appuser`

---

## 🚀 Quick Start

### Prerequisites
- [Docker](https://docs.docker.com/get-docker/) installed
- [Docker Compose](https://docs.docker.com/compose/install/) installed

### 1. Clone the repo
```bash
git clone https://github.com/YOUR_USERNAME/docker-web-server.git
cd docker-web-server
```

### 2. Deploy (one command)
```bash
bash scripts/deploy.sh up
```

### 3. Test it
```bash
curl http://localhost/health
curl http://localhost/api/info
curl -X POST http://localhost/api/echo -H "Content-Type: application/json" -d '{"hello":"world"}'
```

---

## 📁 Project Structure

```
docker-web-server/
├── app/
│   ├── app.py              # Flask application
│   ├── requirements.txt    # Python dependencies
│   └── Dockerfile          # Multi-stage image build
├── nginx/
│   └── nginx.conf          # Reverse proxy config
├── scripts/
│   └── deploy.sh           # Automation script (build, start, restart)
├── .github/
│   └── workflows/
│       └── ci.yml          # GitHub Actions CI/CD pipeline
├── docker-compose.yml      # Full stack orchestration
└── README.md
```

---

## 🛠️ Script Usage

```bash
bash scripts/deploy.sh up        # Build images and start containers
bash scripts/deploy.sh down      # Stop and remove containers
bash scripts/deploy.sh restart   # Restart running containers
bash scripts/deploy.sh logs      # Stream container logs
bash scripts/deploy.sh status    # Show container status
```

---

## 🔌 API Endpoints

| Method | Endpoint    | Description            |
|--------|-------------|------------------------|
| GET    | `/`         | Welcome message        |
| GET    | `/health`   | Health check + uptime  |
| GET    | `/api/info` | System info            |
| POST   | `/api/echo` | Echo JSON payload      |

---

## ⚙️ CI/CD Pipeline

On every push to `main`, GitHub Actions will:
1. Build the Docker image
2. Start the full stack with `docker-compose`
3. Wait for the Flask health check to pass
4. Run smoke tests on `/health` and `/api/info`
5. Push the tagged image to Docker Hub *(requires secrets)*

### Required GitHub Secrets
| Secret               | Description             |
|----------------------|-------------------------|
| `DOCKERHUB_USERNAME` | Your Docker Hub username |
| `DOCKERHUB_TOKEN`    | Docker Hub access token  |

---

## 📖 What I Learned / Built

- Containerising a Python web app with a **multi-stage Dockerfile** to keep image size small
- Configuring **Nginx as a reverse proxy** to forward traffic to a Gunicorn/Flask backend
- Writing **Bash automation scripts** to manage Docker lifecycle (build → run → restart)
- Orchestrating multi-container services with **Docker Compose**
- Setting up a **GitHub Actions pipeline** for automated build & test on every commit

---

## 📜 License

MIT © [Your Name](https://github.com/YOUR_USERNAME)
