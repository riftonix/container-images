FROM docker.io/chainguard/wolfi-base:latest@sha256:dc17cfca41dcfd5aad6efab3e3c74708112ceef2f53f08fb09c9e5db8cb55127

ARG LVM_PACKAGE_VERSION

RUN apk add --no-cache "lvm2=${LVM_PACKAGE_VERSION}"

CMD ["sleep", "infinity"]
