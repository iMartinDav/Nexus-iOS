#!/bin/bash
echo "==> Post-Build: Checking warnings..."
grep "warning:" build.log || echo "No warnings."
