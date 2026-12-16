FROM docker.io/chainguard/wolfi-base:latest@sha256:349d1adbd25aa286f696c7b98fecf82e61949dffb6bc10f408958125ef678464

ARG LVM_PACKAGE_VERSION

RUN apk add --no-cache "lvm2=${LVM_PACKAGE_VERSION}"

CMD ["sleep", "infinity"]
