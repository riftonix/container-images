FROM docker.io/chainguard/wolfi-base:latest@sha256:d755c5d7723c17bc9a1baed5b1461ebf50e94a39c7b306dfee2862eeb8ff4dcc

ARG LVM_PACKAGE_VERSION

RUN apk add --no-cache "lvm2=${LVM_PACKAGE_VERSION}"

CMD ["sleep", "infinity"]
