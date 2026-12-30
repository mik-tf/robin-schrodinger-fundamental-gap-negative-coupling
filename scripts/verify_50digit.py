#!/usr/bin/env python3
"""50-digit verification wrapper delegating to code/verify_robin_gap.py."""
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.exit(subprocess.call([sys.executable, "-I", str(ROOT / "code" / "verify_robin_gap.py"), "--mpmath"]))
