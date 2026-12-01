#!/usr/bin/env python3
"""Jalankan semua spec batch terhadap mock server lokal; laporkan yang tidak VALID."""
import os
import subprocess
import sys
import time

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SH = os.path.join(BASE, "secretverify")
MOCK = os.path.join(BASE, "tests", "mock_server.py")

srv = subprocess.Popen([sys.executable, MOCK, "0"], stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True)
try:
    port = int(srv.stdout.readline().strip())
    env = dict(os.environ, SV_MOCK_BASE=f"http://127.0.0.1:{port}")
    out = subprocess.check_output(["bash", SH, "--list-validators"], text=True)
    lines = []
    limit = int(os.environ.get("LIMIT", "0"))
    offset = int(os.environ.get("OFFSET", "0"))
    for ln in out.splitlines():
        if ln.strip():
            if offset > 0:
                offset -= 1
                continue
            pat = ln.split("\t", 1)[0]
            lines.append(f"[CRITICAL] {pat} | DUMMY_VALID | https://example.test/x")
            if limit and len(lines) >= limit:
                break
    with open("/tmp/all_specs.txt", "w") as f:
        f.write("\n".join(lines) + "\n")
    p = subprocess.run(["bash", SH, "--batch", "/tmp/all_specs.txt", "--timeout", "2", "--quiet"],
                       env=env, capture_output=True, text=True, timeout=180)
    print("rc", p.returncode)
    counts = {}
    bad = []
    for ln in p.stdout.splitlines():
        status = ln.split("]", 1)[0].lstrip("[")
        counts[status] = counts.get(status, 0) + 1
        if status not in ("VALID", "MANUAL"):
            bad.append(ln)
    print("counts", counts)
    print("non-valid/manual:")
    for ln in bad:
        print(ln)
    if p.stderr.strip():
        print("stderr:", p.stderr[:1000])
finally:
    srv.terminate()
    try:
        srv.wait(timeout=5)
    except Exception:
        srv.kill()
