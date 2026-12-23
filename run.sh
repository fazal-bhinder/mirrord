command -v bazel || npm i -g @bazel/bazelisk
bazel run //:lint 2>&1 | grep -n -A25 "^=== ty\|error\[" | head -80
