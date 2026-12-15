#!/data/data/com.termux/files/usr/bin/bash
# 使い方: curl -fsSL https://raw.githubusercontent.com/K-K4to/ccminer-termux/main/install.sh | bash -s ワーカー名
set -e
WORKER="${1:-phone}"
REPO="K-K4to/ccminer-termux"
yes "" | pkg update -y
yes "" | pkg upgrade -o Dpkg::Options::="--force-confold" -y
pkg install -y libjansson libcurl openssl zlib libc++ wget
termux-wake-lock
mkdir -p ~/ccminer && cd ~/ccminer
wget -q -O ccminer.new "https://github.com/$REPO/releases/latest/download/ccminer"
chmod +x ccminer.new && mv ccminer.new ccminer
wget -q -O start.sh "https://raw.githubusercontent.com/$REPO/main/start.sh"
chmod +x start.sh
if [ ! -f config.json ]; then
cat > config.json <<EOF
{
"url": "stratum+tcp://ap.vipor.net:5040",
"user": "RJnBaNMXYS6NkYNYhfF47nUz4NqY5Yst1T.$WORKER",
"pass": "x",
"algo": "verus",
"threads": $(nproc),
"cpu-priority": 5,
"retry-pause": 5,
"api-bind": "127.0.0.1:4068",
"no-extranonce": false
}
EOF
fi
echo "インストール完了: ~/ccminer/start.sh で起動"
