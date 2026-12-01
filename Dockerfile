FROM ruby:3.3-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends chromium chromium-driver default-jre-headless nodejs npm \
    && npm install --global yarn \
    && rm -rf /var/lib/apt/lists/*

COPY --from=node:22-bookworm /usr/local/bin/node /usr/local/bin/node

ENV CHROME_BIN=/usr/bin/chromium
