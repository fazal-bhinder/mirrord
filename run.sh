command -v bazel || npm i -g @bazel/bazelisk
bazel run //:format >/dev/null 2>&1 || true
git diff | tee /tmp/d; [ ! -s /tmp/d ] && echo FORMAT CLEAN
bazel run //:lint 2>&1 | tail -40
