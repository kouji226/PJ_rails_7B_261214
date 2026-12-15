#!/bin/bash

echo "Starting Rails + Sidekiq..."

# Sidekiq起動（バックグラウンド）
bundle exec sidekiq &

# Rails起動
bundle exec rails s -p 3077