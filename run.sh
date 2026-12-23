sudo rm -rf /usr/share/dotnet /usr/local/lib/android /opt/ghc || true
df -h / | tail -1
T=//mirrord/layer-tests/...
case $SHARD in
0) bazel test --build_tests_only --keep_going $T //mirrord/layer/... //mirrord/layer-lib/... --test_output=errors ;;
1) git fetch -q --depth 1 https://github.com/metalbear-co/mirrord.git main
   git checkout -q FETCH_HEAD -- mirrord/layer mirrord/layer-lib
   if bazel test $T --build_tests_only --test_filter=unix_connect_addrlen_normalizes_pathname --test_output=all; then echo "OLD CODE PASSES"; else echo "OLD CODE FAILS (expected)"; fi ;;
2) bazel test $T --build_tests_only --test_filter=unix_connect_addrlen_normalizes_pathname --test_output=all ;;
3) bazel build --config=clippy --keep_going //mirrord/layer/... //mirrord/layer-lib/... $T
   bazel run //:format -- --check
   bazel run //:lint ;;
esac
