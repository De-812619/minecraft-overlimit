#!/usr/bin/env python3
"""ヘッドレス専用サーバーを起動して新規ワールド生成とデータパック読み込みを検証するスモークテスト。"""

from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RUN_DIR = ROOT / "run"

DONE_RE = re.compile(r"Done \([^)]+\)! For help, type \"help\"")
FATAL_PATTERNS = (
    "Registry loading errors",
    "Failed to load function",
    "Failed to load datapacks",
    "Failed to parse",
    "Failed to load registries",
    "Encountered an exception while",
    "UnsupportedOperationException",
    "MixinApplyError",
)


def prepare_run_dir() -> None:
    RUN_DIR.mkdir(parents=True, exist_ok=True)
    (RUN_DIR / "eula.txt").write_text("eula=true\n", encoding="utf-8")
    world_dir = RUN_DIR / "world"
    if world_dir.exists():
        shutil.rmtree(world_dir)


def run_smoke_test(timeout_sec: int) -> int:
    prepare_run_dir()

    cmd = ["./gradlew", "runServer", "--args=--nogui"]
    print(f"[smoke] starting: {' '.join(cmd)}")
    proc = subprocess.Popen(
        cmd,
        cwd=ROOT,
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        bufsize=1,
    )

    done_seen = False
    fatal_lines: list[str] = []
    start = time.monotonic()

    assert proc.stdout is not None
    assert proc.stdin is not None

    try:
        while True:
            if time.monotonic() - start > timeout_sec:
                print(f"[smoke] ERROR: timed out after {timeout_sec}s", file=sys.stderr)
                proc.kill()
                return 1

            line = proc.stdout.readline()
            if not line:
                if proc.poll() is not None:
                    break
                time.sleep(0.05)
                continue

            stripped = line.rstrip("\n")
            print(stripped, flush=True)

            if any(pat in stripped for pat in FATAL_PATTERNS):
                fatal_lines.append(stripped)

            if not done_seen and DONE_RE.search(stripped):
                done_seen = True
                print("[smoke] server ready; sending 'stop'...")
                try:
                    proc.stdin.write("stop\n")
                    proc.stdin.flush()
                except BrokenPipeError:
                    pass
    finally:
        if proc.poll() is None:
            proc.terminate()
            try:
                proc.wait(timeout=15)
            except subprocess.TimeoutExpired:
                proc.kill()

    rc = proc.wait()
    print(f"[smoke] process exited with code {rc}")

    if fatal_lines:
        print("[smoke] FAIL: fatal log lines detected:", file=sys.stderr)
        for fl in fatal_lines:
            print(f"  {fl}", file=sys.stderr)
        return 1

    if not done_seen:
        print("[smoke] FAIL: server never reached 'Done (...)!' state", file=sys.stderr)
        return 1

    if rc != 0:
        print(f"[smoke] FAIL: non-zero exit code {rc}", file=sys.stderr)
        return 1

    print("[smoke] PASS: world generation and datapack loading succeeded with 0 fatal errors.")
    return 0


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--timeout",
        type=int,
        default=180,
        help="タイムアウト秒数（既定: 180）",
    )
    args = parser.parse_args()
    raise SystemExit(run_smoke_test(args.timeout))


if __name__ == "__main__":
    main()
