export MSYS2_ARG_CONV_EXCL="*"
command -v bazel || npm i -g @bazel/bazelisk
R="--windows_enable_symlinks --output_user_root=C:/b"
F="--config=ci --keep_going --test_output=errors"
M=mirrord/layer-win/src/hooks/socket/mod.rs
case $SHARD in
0) bazel $R test $F //mirrord/layer-tests:socketpair //mirrord/layer-tests:self_connect ;;
1) bazel $R build --config=ci --config=clippy //mirrord/layer-tests/... ;;
2) sed -i "1258,1330s/return connect_result.into();/return connect_result.result();/" $M; git diff --stat
   bazel $R test $F //mirrord/layer-tests:socketpair && echo "MANAGED PASSED (bad)" || echo "MANAGED FAILED (expected)" ;;
3) sed -i "s/^    connect_fn(raw_addr).into()/    connect_fn(raw_addr).result()/" $M; git diff --stat
   bazel $R test $F //mirrord/layer-tests:socketpair && echo "FALLBACK PASSED (bad)" || echo "FALLBACK FAILED (expected)" ;;
esac
