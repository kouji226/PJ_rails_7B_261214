# 1. ベースイメージの指定
FROM ruby:3.2.3-slim

# 2. 必要なシステムパッケージ、Node.js、Yarnのインストール
# 💡 キャッシュバグを避けるため、Debian標準の安全なリポジトリからのみインストールします
RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libpq-dev \
    curl \
    gnupg2 \
    git \
    nodejs \
    npm \
  && npm install --global yarn \
  && rm -rf /var/lib/apt/lists/*

# 3. 作業ディレクトリの設定
WORKDIR /app

# 4. Gemのインストール（キャッシュ効率化のため先にコピー）
COPY Gemfile Gemfile.lock /app/
RUN bundle install

# 5. JavaScriptパッケージのインストール
COPY package.json yarn.lock /app/
RUN yarn install --check-files

# 6. アプリケーションコード全体のコピー
COPY . /app

# 7. サーバー起動スクリプトの準備（entrypoint）
COPY entrypoint.sh /usr/bin/
RUN chmod +x /usr/bin/entrypoint.sh
ENTRYPOINT ["entrypoint.sh"]

# 8. デフォルトの起動コマンド
CMD ["rails", "server", "-b", "0.0.0.0"]
