#!/bin/bash
# Start Bartman's fs-uae with the ROM as Kickstart and its GDB server on
# :2345, print "EMULATOR READY" once the port listens (VS Code waits for
# that line), then stay in the foreground until the emulator exits.
#
# Bartman's GDB server accepts ONE connection per emulator run, so every
# debug session starts a fresh emulator (any old instance for this ROM is
# killed first).
#
#   tools/run-emu.sh [rom] [model] [cpu] model: A500 (default), A1200, ...
#                                        cpu: e.g. 68030 = fast, not cycle-exact
#   HEADLESS=1 tools/run-emu.sh         no window (automated tests)
#   CHIP=512 FAST=8192 tools/run-emu.sh memory in KB (default 2048 chip, 0 fast)

ROM=$(realpath "${1:-build_bartman/diagrom.rom}")
MODEL=${2:-A500}
CPU=${3:-}            # e.g. 68030; empty = model default
CPUOPTS=()
if [ -n "$CPU" ]; then
	CPUOPTS=(--cpu="$CPU" --uae_cpu_speed=max --uae_cpu_cycle_exact=false --uae_cycle_exact=false)
fi
BARTDIR=${BARTDIR:-$HOME/.vscode/extensions/bartmanabyss.amiga-debug-1.8.2/bin/linux}
STATE=${XDG_CACHE_HOME:-$HOME/.cache}/diagrom-bartman-fsuae
CHIP=${CHIP:-2048}     # KB
FAST=${FAST:-0}        # KB

echo "EMULATOR STARTING $ROM"
[ -f "$ROM" ] || { echo "EMULATOR FAILED no ROM: $ROM"; exit 1; }
pkill -9 -f "kickstart_file=$ROM" 2>/dev/null && sleep 0.5
mkdir -p "$STATE"

if [ -n "$HEADLESS" ]; then
	export SDL_VIDEODRIVER=dummy SDL_AUDIODRIVER=dummy
fi

cd "$BARTDIR/fs-uae" || exit 1
./fs-uae --amiga_model="$MODEL" --kickstart_file="$ROM" \
	--chip_memory=$CHIP --slow_memory=0 --fast_memory=$FAST \
	"${CPUOPTS[@]}" \
	--remote_debugger=60 --remote_debugger_port=2345 \
	--remote_debugger_trigger= --automatic_input_grab=0 \
	--base_dir="$STATE" > "$STATE/stdout.log" 2>&1 < /dev/null &
EMU=$!

for _ in $(seq 40); do
	if ss -ltn 2>/dev/null | grep -q ':2345 '; then
		echo "EMULATOR READY (pid $EMU, gdb server localhost:2345)"
		wait $EMU
		exit 0
	fi
	kill -0 $EMU 2>/dev/null || break
	sleep 0.25
done
echo "EMULATOR FAILED to open gdb server, see $STATE/Cache/Logs/fs-uae.log.txt"
kill -9 $EMU 2>/dev/null
exit 1
