export MSYS2_ARG_CONV_EXCL="*"
command -v bazel || npm i -g @bazel/bazelisk
bazel --windows_enable_symlinks --output_user_root=C:/b test --config=ci --test_timeout=900 --test_output=errors //mirrord/layer-lib:unit_tests
