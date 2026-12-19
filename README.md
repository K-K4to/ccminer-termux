# ccminer-termux

Prebuilt [ccminer](https://github.com/monkins1010/ccminer) for mining **Verus (VRSC)** on Android with **Termux**, supporting **VerusHash 2.3** (activated December 2026).

The binary is built in Termux from the `ARM` branch of [monkins1010/ccminer](https://github.com/monkins1010/ccminer) without modifications. The exact source commit is listed in each [release](../../releases).

> **Disclaimer:** Provided as is, with no warranty. Use at your own risk. Mining keeps your device under constant load, which generates heat and wears the battery.

## Requirements

- Android device with a **64-bit (arm64/aarch64)** OS
- CPU with **AES** instructions (ARMv8 Crypto Extensions)
- [Termux](https://github.com/termux/termux-app/releases) from GitHub or F-Droid (the Google Play version is outdated)

Check your device in Termux:

```sh
dpkg --print-architecture; nproc; grep -m1 -ow aes /proc/cpuinfo || echo "no AES"
```

You need `aarch64`, the number of CPU cores, and `aes`. If you see `arm` or `no AES`, this build will not run on your device.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/K-K4to/ccminer-termux/main/install.sh | bash -s [WALLET_ADDRESS] [WORKER_NAME] [POOL_URL]
```

| Argument | Required | Default |
|---|---|---|
| `WALLET_ADDRESS` | No | Maintainer's address (see note) |
| `WORKER_NAME` | No | Your device model |
| `POOL_URL` | No | `sg.vipor.net:5040`, failing over to `cn.vipor.net:5040` |

> **Note:** If you omit `WALLET_ADDRESS`, you will mine to the maintainer's address as a donation. Thank you! To receive the rewards yourself, pass your own Verus address.

To set only a worker name and keep the default address, pass an empty string: `bash -s "" myphone`

Pick a pool server close to you for lower latency. Without `POOL_URL`, the miner uses Vipor Singapore and switches to Vipor Hong Kong after 3 failed connection attempts. Threads are set to the number of CPU cores automatically.

## Start / Stop

```sh
~/ccminer/start.sh   # start
# Ctrl + C           # stop
```

## Update

Run the installer again without arguments. It replaces the miner binary and keeps your `config.json`.

```sh
curl -fsSL https://raw.githubusercontent.com/K-K4to/ccminer-termux/main/install.sh | bash
```

## Configuration

Edit `~/ccminer/config.json` to change the pool, wallet, worker name or threads.

## Tips

- Disable battery optimization for Termux, or the miner may be stopped in the background.
- If your device can limit charging (e.g. stop at 80–85%), turn it on. Constant charging under load causes batteries to swell.
- Keep the device cool. Phones throttle quickly when hot.
- Give the hashrate 30–60 minutes to stabilize.

## Build from source

Run this in Termux:

```sh
pkg install -y git clang make automake autoconf libtool pkg-config libcurl openssl libjansson
git clone --single-branch -b ARM https://github.com/monkins1010/ccminer.git
cd ccminer && chmod +x *.sh && ./build.sh
```

## License

ccminer is licensed under the GPL. Source code: [monkins1010/ccminer](https://github.com/monkins1010/ccminer) (`ARM` branch). The scripts in this repository are provided under the same terms.
