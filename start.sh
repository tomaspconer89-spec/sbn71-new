#!/usr/bin/env bash
# Easy start script for LeadPoet SN71 miner
# Usage:  ./start.sh <HOTKEY>
# Example: ./start.sh veil

set -e
cd "$(dirname "$0")"

if [ -z "$1" ]; then
  echo "Usage: ./start.sh <HOTKEY>"
  echo "Example: ./start.sh veil"
  exit 1
fi

HOTKEY="$1"
WALLET="YOUR_COLDKEY_NAME"
LOG="miner.log"

if [ -d "venv" ]; then
  source venv/bin/activate
elif [ -d "venv312" ]; then
  source venv312/bin/activate
else
  echo "No venv found. Run: python3 -m venv venv && source venv/bin/activate && pip install -e ."
  exit 1
fi

echo "========================================="
echo "  LeadPoet SN71 Miner"
echo "  Wallet:  $WALLET"
echo "  Hotkey:  $HOTKEY"
echo "  Log:     $LOG"
echo "========================================="

export PYTHONUNBUFFERED=1

python -u neurons/miner.py \
  --wallet_name "$WALLET" \
  --wallet_hotkey "$HOTKEY" \
  --netuid 71 \
  --subtensor_network finney \
  2>&1 | tee -a "$LOG"
