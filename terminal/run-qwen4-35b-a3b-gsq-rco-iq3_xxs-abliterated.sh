#!/bin/sh
export LD_LIBRARY_PATH="/opt/rocm/core-10.0/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export STRATA_ROCBLAS_TUNING="/home/ubuntu/develop/Strata/terminal/tools/hip/gfx1150-rocblas-5.6.0.8d1ae90e.txt"
export ROCBLAS_LIBRARY_DIR="/opt/rocm/core-10.0/lib/rocblas/library"
ulimit -l unlimited 2>/dev/null || true
cd "/home/ubuntu/develop/Strata/terminal"
exec "/home/ubuntu/develop/Strata/terminal/.venv/bin/python" "/home/ubuntu/develop/Strata/terminal/serve/server.py" "--engine" "strata" "--config" "/home/ubuntu/develop/Strata/terminal/strata-qwen4-35b-a3b-gsq-rco-iq3_xxs-abliterated.json" "--port" "8080" "--open"
