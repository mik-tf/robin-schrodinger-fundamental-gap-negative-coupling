"""Master reproduction runner (MT-80) for:
1D Robin Schrodinger Fundamental Gap for All Convex Potentials Across Negative Couplings.
"""
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


def run_step(cmd, label):
    print(f"--- Running {label}: {' '.join(cmd)} ---")
    res = subprocess.run(cmd, cwd=str(HERE.parent))
    if res.returncode != 0:
        print(f"FAIL: {label} exited with {res.returncode}", file=sys.stderr)
        sys.exit(res.returncode)


def main():
    run_step(["bash", str(HERE / "run_c99.sh")], "Zero-libm C99 Interval Certifier")
    run_step([sys.executable, "-I", str(HERE / "verify_robin_gap.py"), "--exact"], "Exact Rational Checks")
    run_step([sys.executable, "-I", str(HERE / "verify_robin_gap.py"), "--mpmath"], "50-Digit mpmath Airy & Spectral Checks")
    run_step([sys.executable, "-I", str(HERE / "verify_robin_gap.py"), "--scan"], "Adversarial Boundary Scan")
    run_step([sys.executable, "-I", str(HERE / "verify_robin_gap.py"), "--sabotage"], "Paired Sabotage Controls")
    print("ALL PASS")


if __name__ == "__main__":
    main()
