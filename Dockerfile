FROM alpine:latest

RUN apk add --no-cache bash coreutils util-linux

COPY file_worker.sh /usr/local/bin/file_worker.sh

RUN chmod +x /usr/local/bin/file_worker.sh

CMD ["/usr/local/bin/file_worker.sh"]
