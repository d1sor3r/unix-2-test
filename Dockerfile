FROM debian:12-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    coreutils \
    util-linux \
    ca-certificates \
    wget \
    xz-utils \
    gnupg \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/app

COPY file_worker.sh /opt/app/file_worker.sh
RUN chmod +x /opt/app/file_worker.sh

VOLUME ["/shared"]

ENTRYPOINT ["/opt/app/file_worker.sh"]
