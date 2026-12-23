command -v bazel || npm i -g @bazel/bazelisk
bazel run //:lint > /tmp/l.log 2>&1 && echo LINT_OK || echo LINT_FAIL
grep -n -A25 "error\[" /tmp/l.log | head -80; tail -40 /tmp/l.log
