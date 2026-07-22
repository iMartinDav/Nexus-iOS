---
name: Tuist Caching
description: Optimizing build times with Tuist caching
tags: [tuist, caching, ci]
---
# Tuist Caching

To speed up builds in CI or local environments:

```bash
# Warm up the cache
tuist cache warm

# Generate project using binaries for dependencies
tuist generate
```
Use `tuist test` which automatically leverages cached frameworks to only run tests for affected modules.
