#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
#  deploy.sh — Build, (re)start, and verify the web server
# ─────────────────────────────────────────────────────────────
set -euo pipefail

GREEN="\033[0;32m"
YELLOW="\033[1;33m"
RED="\033[0;31m"
NC="\033[0m"

log()  { echo -e "${GREEN}[deploy]${NC} $*"; }
warn() { echo -e "${YELLOW}[warn]${NC}   $*"; }
die()  { echo -e "${RED}[error]${NC}  $*" >&2; exit 1; }

# ── Checks ────────────────────────────────────────────────────
command -v docker            &>/dev/null || die "Docker not installed."
command -v docker-compose    &>/dev/null || \
  docker compose version     &>/dev/null || die "Docker Compose not installed."

# ── Args ──────────────────────────────────────────────────────
ACTION="${1:-up}"     # up | down | restart | logs | status
PORT="${2:-80}"

case "$ACTION" in

  up)
    log "Building images..."
    docker compose build --no-cache

    log "Starting containers (host port: $PORT → nginx:80)..."
    # Swap port if non-default
    PORT=$PORT docker compose up -d

    log "Waiting for health checks..."
    sleep 8

    STATUS=$(docker inspect --format='{{.State.Health.Status}}' flask_app 2>/dev/null || echo "unknown")
    if [[ "$STATUS" == "healthy" ]]; then
      log "Flask is healthy ✓"
    else
      warn "Flask health status: $STATUS (may still be starting)"
    fi

    log "Server is up → http://localhost:$PORT"
    log "Try: curl http://localhost:$PORT/health"
    ;;

  down)
    log "Stopping containers..."
    docker compose down
    log "Done."
    ;;

  restart)
    log "Restarting containers..."
    docker compose restart
    log "Restarted. Port: $PORT"
    ;;

  logs)
    docker compose logs -f
    ;;

  status)
    docker compose ps
    ;;

  *)
    echo "Usage: $0 {up|down|restart|logs|status} [port]"
    exit 1
    ;;
esac
