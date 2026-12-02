FROM ubuntu:20.04

# Emojicode 1.0 beta 2 (February 2020) is the latest release. It links with
# the system C++ compiler and needs the ncurses 5 ABI.
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl g++ libtinfo5 procps \
 && rm -rf /var/lib/apt/lists/*

ARG EMOJICODE_VERSION=1.0-beta.2
RUN curl -fsSL "https://github.com/emojicode/emojicode/releases/download/v${EMOJICODE_VERSION}/Emojicode-${EMOJICODE_VERSION}-Linux-x86_64.tar.gz" \
      | tar xz -C /opt \
 && cd "/opt/Emojicode-${EMOJICODE_VERSION}-Linux-x86_64" \
 && install -m 755 emojicodec /usr/local/bin/emojicodec \
 && mkdir -p /usr/local/EmojicodePackages /usr/local/include/emojicode \
 && cp -r packages/* /usr/local/EmojicodePackages/ \
 && cp -r include/* /usr/local/include/emojicode/ \
 && rm -rf "/opt/Emojicode-${EMOJICODE_VERSION}-Linux-x86_64"

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    LARAVEL_SMILEY_CONTAINER=1

WORKDIR /app
EXPOSE 8000

CMD ["sh", "/app/docker/entrypoint.sh"]
