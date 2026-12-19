#!/data/data/com.termux/files/usr/bin/bash
# ccminer-termux installer / updater
#
# Install:
#   curl -fsSL https://raw.githubusercontent.com/K-K4to/ccminer-termux/main/install.sh | bash -s [WALLET_ADDRESS] [WORKER_NAME] [POOL_URL]
# Update (keeps your existing config.json):
#   curl -fsSL https://raw.githubusercontent.com/K-K4to/ccminer-termux/main/install.sh | bash
#
# If WALLET_ADDRESS is omitted, the maintainer's address is used (donation).
# If POOL_URL is omitted, Vipor Singapore is used, with Vipor Hong Kong as failover.

main() {
  set -e
  local REPO="K-K4to/ccminer-termux"
  local DIR="$HOME/ccminer"
  local WALLET="${1:-RJnBaNMXYS6NkYNYhfF47nUz4NqY5Yst1T}"
  local WORKER="${2:-$(getprop ro.product.model 2>/dev/null | tr -cd '[:alnum:]')}"
  local POOL="$3"
  local THREADS
  THREADS="$(nproc --all)"
  WORKER="${WORKER:-termux}"

  echo "[1/4] Updating packages..."
  yes "" | pkg update -y
  yes "" | pkg upgrade -y -o Dpkg::Options::="--force-confold"

  echo "[2/4] Installing dependencies..."
  pkg install -y libjansson libcurl openssl zlib libc++ wget </dev/null
  termux-wake-lock || true

  echo "[3/4] Downloading the latest miner..."
  mkdir -p "$DIR" && cd "$DIR"
  wget -q -O ccminer.new "https://github.com/$REPO/releases/latest/download/ccminer"
  chmod +x ccminer.new && mv ccminer.new ccminer
  wget -q -O start.sh "https://raw.githubusercontent.com/$REPO/main/start.sh"
  chmod +x start.sh

  if [ -f config.json ]; then
    echo "[4/4] Keeping existing config.json"
  else
    local POOLS
    if [ -n "$POOL" ]; then
      POOLS="    { \"name\": \"custom\", \"url\": \"$POOL\", \"timeout\": 180, \"disabled\": 0 }"
    else
      POOLS="    { \"name\": \"vipor-sg\", \"url\": \"stratum+tcp://sg.vipor.net:5040\", \"timeout\": 180, \"disabled\": 0 },
    { \"name\": \"vipor-cn\", \"url\": \"stratum+tcp://cn.vipor.net:5040\", \"timeout\": 180, \"disabled\": 0 }"
    fi
    echo "[4/4] Creating config.json (worker: $WORKER, threads: $THREADS)"
    cat > config.json <<EOF
{
  "pools": [
$POOLS
  ],
  "user": "$WALLET.$WORKER",
  "pass": "x",
  "algo": "verus",
  "threads": $THREADS,
  "cpu-priority": 5,
  "retries": 3,
  "retry-pause": 5,
  "api-bind": "127.0.0.1:4068",
  "no-extranonce": false
}
EOF
  fi

  echo "Done. Start mining with: ~/ccminer/start.sh"
}

main "$@"
