# alpine:3.25.0, pinned by digest (multi-arch index) so a rebuild of the same commit uses the same base image.
FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

ADD pulsarctl /usr/local/bin/pulsarctl

RUN apk add --no-cache --upgrade busybox busybox-binsh ssl_client tzdata ca-certificates \
    && chmod +x /usr/local/bin/pulsarctl
