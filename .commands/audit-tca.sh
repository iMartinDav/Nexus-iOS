#!/bin/bash
echo "==> Auditing TCA code..."
grep -r "var state" Sources/ || echo "No mutable state anti-patterns found."
grep -r "Effect<" Sources/ | grep -v "cancellable(id:" || echo "Warning: Cancellable IDs might be missing."
grep -r "class" Sources/ | grep -v "final" || echo "Warning: Non-Sendable types."
