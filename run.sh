command -v bazel || npm i -g @bazel/bazelisk
bazel run //:format >/dev/null 2>&1 || true
git diff | tee /tmp/d; [ ! -s /tmp/d ] && echo FORMAT CLEAN
bazel run //:lint > /tmp/l 2>&1 && echo LINT OK || { grep -nE "socketpair|error\[|unresolved|These checks" -A6 /tmp/l | grep -v "├\|│" | tail -60; exit 1; }
