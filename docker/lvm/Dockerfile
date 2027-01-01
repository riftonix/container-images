FROM docker.io/chainguard/wolfi-base:latest@sha256:74d536b01031e1db25591bbad60e580f3cd971931b0137514156327da6b1ab3b

ARG LVM_PACKAGE_VERSION

RUN apk add --no-cache "lvm2=${LVM_PACKAGE_VERSION}"

CMD ["sleep", "infinity"]
