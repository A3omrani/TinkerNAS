#!/usr/bin/env bash
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo 'Run as root'; exit 1; }
[[ $(dpkg --print-architecture) == armhf ]] || { echo 'Expected armhf'; exit 1; }
# shellcheck source=/dev/null
. /etc/os-release
[[ ${ID:-} == debian || ${ID:-} == ubuntu ]] || { echo 'Unsupported base'; exit 1; }
apt-get update
apt-get install -y --no-install-recommends samba nfs-kernel-server smartmontools util-linux
if [[ ${INSTALL_TRANSMISSION:-0} == 1 ]]; then
  apt-get install -y transmission-daemon
  systemctl disable --now transmission-daemon
fi
echo 'Packages installed. Configure authenticated shares and firewall before use.'
