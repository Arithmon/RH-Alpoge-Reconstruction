#!/usr/bin/env bash
set -euo pipefail

audit="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
work="${1:-./source-trace-reproduction}"
mkdir -p -- "$work"
work="$(cd -- "$work" && pwd)"
cache="$work/rh-original-cache"
companion="$work/rh-cache-companions"
receipts="$work/receipts"
pin=dfb571ff830b527224f1af09b00c7cccfc3b7ab3
toolchain=leanprover/lean4:v4.33.1
modules=(RetainedCore SelectedHyps LiveProducer Export Concrete NativeWindowNine SourceTrace)
export PATH="$HOME/.elan/bin:$PATH"
export LC_ALL=C
ulimit -n "$(ulimit -Hn)" || true

wait_for_lean() {
    while ps -C lean,leanchecker -o pid= | grep -q '[0-9]'; do
        sleep 5
    done
}

for command in git elan lake python3 zstd timeout ps; do
    command -v "$command" >/dev/null
done
if (( $(cat /proc/sys/vm/max_map_count) < 300000 )); then
    printf '%s\n' 'vm.max_map_count must be at least 300000' >&2
    exit 1
fi
mkdir -p "$receipts" "$companion/NativeFamily" "$companion/.lake/build/lib/lean/NativeFamily"
if [[ ! -d "$cache/.git" ]]; then
    git -c core.autocrlf=false clone --no-checkout \
        https://github.com/homeowmorphism/riemann-hypothesis-original.git "$cache"
    git -C "$cache" -c core.autocrlf=false checkout --detach "$pin"
fi
[[ "$(git -C "$cache" rev-parse HEAD)" == "$pin" ]]
original_tree=b41b516b1f7baee4d83ced235ecc71fd43c97695
cache_tree=24df20b62d9976ccd20da819bc20b16f808f0fdd
[[ "$(git -C "$cache" rev-parse HEAD:src)" == "$cache_tree" ]]
[[ "$(git -C "$cache" diff --name-status "$original_tree" "$cache_tree")" == $'A\tChallenge.lean' ]]
[[ -z "$(git -C "$cache" status --porcelain -- src lean-toolchain lakefile.toml lake-manifest.json)" ]]
[[ "$(cat "$cache/lean-toolchain")" == "$toolchain" ]]
elan toolchain install "$toolchain"
python3 "$audit/reproduction-config/materialize-deps.py" "$cache"
(
    cd "$cache"
    wait_for_lean
    lake exe cache get 2>&1 | tee "$receipts/cache-get.log"
    lake build --no-build 2>&1 | tee "$receipts/no-build.log"
    grep -F 'All targets up-to-date' "$receipts/no-build.log"
)
cp "$audit/reproduction-config/"{lean-toolchain,lakefile.toml,lake-manifest.json} "$companion/"
python3 "$audit/reproduction-config/check.py" sources "$audit" "$companion"

run_logged() {
    local label="$1" threads="$2" limit="$3"
    shift 3
    local code=0
    wait_for_lean
    LEAN_NUM_THREADS="$threads" /usr/bin/time -v -o "$receipts/$label.time.txt" \
        timeout --kill-after=30s "$limit" "$@" >"$receipts/$label.log" 2>&1 || code=$?
    printf '%s\n' "$code" >"$receipts/$label.exit"
    if (( code != 0 )); then
        printf '%s failed; see %s\n' "$label" "$receipts/$label.log" >&2
        return "$code"
    fi
}

cd "$companion"
for name in "${modules[@]}"; do
    object=".lake/build/lib/lean/NativeFamily/$name.olean"
    run_logged "$name.compile" 4 1800 lake env lean --profile --tstack=400000 \
        -DautoImplicit=false -DrelaxedAutoImplicit=false -DmaxSynthPendingDepth=3 \
        -DmaxHeartbeats=4000000 --root="$companion" -o "$object" "NativeFamily/$name.lean"
    sha256sum "$object" >"$receipts/$name.olean.sha256"
done
python3 "$audit/reproduction-config/check.py" axioms "$audit" "$receipts"
for name in "${modules[@]}"; do
    run_logged "$name.replay" 1 600 lake env leanchecker -v "NativeFamily.$name"
done
printf 'All seven companion checks passed. Logs: %s\n' "$receipts"
