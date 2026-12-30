FROM docker.io/chainguard/wolfi-base:latest@sha256:c9fed9cbb8ca6037d15ebc1f6d5f04fbc19be26b558e8f678396a9ada2651f32

ARG LVM_PACKAGE_VERSION

RUN apk add --no-cache "lvm2=${LVM_PACKAGE_VERSION}"

CMD ["sleep", "infinity"]
