#!/bin/bash
set -e

# 以前のpidが存在する場合は削除
rm -f /app/tmp/pids/server.pid

# DockerfileのCMDで渡されたコマンド（rails s）を実行
exec "$@"
