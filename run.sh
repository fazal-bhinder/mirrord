export MSYS2_ARG_CONV_EXCL="*"
command -v bazel || npm i -g @bazel/bazelisk
R="--windows_enable_symlinks --output_user_root=C:/b"
F="--config=ci --keep_going --test_output=errors"
case $SHARD in
0) bazel $R test $F //mirrord/layer-win/... //mirrord/layer-tests:win_file_attributes //mirrord/layer-tests:socketpair //mirrord/layer-tests:fileops ;;
1) bazel $R build --config=ci --config=clippy //mirrord/layer-win/... //mirrord/layer-tests/... ;;
2) git fetch -q https://github.com/metalbear-co/mirrord.git main; git checkout 099c400 -- mirrord/layer-win
   bazel $R test $F //mirrord/layer-tests:win_file_attributes && echo "OLD PASSED (bad)" || echo "OLD FAILED (expected)" ;;
esac
