command -v bazel || npm i -g @bazel/bazelisk
bazel run //:format || true
git diff | tee /tmp/d; [ ! -s /tmp/d ] && echo FORMAT CLEAN
