ARG UPDATECLI_VERSION
ARG HELM_VERSION

FROM ghcr.io/updatecli/updatecli:v${UPDATECLI_VERSION} AS updatecli

FROM docker.io/alpine/helm:${HELM_VERSION} AS helm

FROM docker.io/nikolaik/python-nodejs:python3.14-nodejs26@sha256:5674f96c29b35b6dba2229f6255375c285692cc6874bf276feda0fea417aa2ad

ARG PYTHON_VERSION
ARG NODE_VERSION
ARG PYYAML_VERSION
ARG HELM_VERSION

COPY --from=updatecli /usr/local/bin/updatecli /usr/local/bin/updatecli
COPY --from=helm /usr/bin/helm /usr/local/bin/helm

RUN pip install --no-cache-dir --root-user-action=ignore "PyYAML==${PYYAML_VERSION}" \
 && test "$(python -c 'import sys; print("%d.%d" % sys.version_info[:2])')" = "${PYTHON_VERSION}" \
 && test "$(node -p 'process.versions.node.split(".")[0]')" = "${NODE_VERSION}" \
 && python -c 'import yaml' \
 && updatecli version \
 && test "$(helm version --template '{{.Version}}')" = "v${HELM_VERSION}" \
 && git --version \
 && npx --version

USER pn
WORKDIR /home/pn
