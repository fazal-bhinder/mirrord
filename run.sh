export MSYS2_ARG_CONV_EXCL="*"
command -v bazel || npm i -g @bazel/bazelisk
R="--windows_enable_symlinks --output_user_root=C:/b"
F="--config=ci --keep_going --test_output=errors"
case $SHARD in
0) bazel $R test $F //mirrord/layer-win/... //mirrord/layer-tests:win_file_attributes //mirrord/layer-tests:socketpair //mirrord/layer-tests:fileops ;;
1) bazel $R build --config=ci --config=clippy //mirrord/layer-win/... //mirrord/layer-tests/... ;;
2) sed -i "s/Answer::Original => {/Answer::Original => { if true { return STATUS_OBJECT_PATH_NOT_FOUND; }/" mirrord/layer-win/src/hooks/files/ops/query_attributes.rs; git diff --stat
   bazel $R test $F //mirrord/layer-tests:win_file_attributes && echo "NO FALLBACK PASSED (bad)" || echo "NO FALLBACK FAILED (expected)" ;;
esac
