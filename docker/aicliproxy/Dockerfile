ARG CLIPROXYAPI_VERSION

FROM --platform=$BUILDPLATFORM eceasy/cli-proxy-api:${CLIPROXYAPI_VERSION} AS downloads

ARG CLIPROXYAPI_VERSION
ARG TARGETARCH
ARG AGY_VERSION
ARG CLIPROXY_ANTIGRAVITY_VERSION
ARG PII_FILTER_VERSION

RUN apt-get update \
 && apt-get install -y --no-install-recommends curl jq unzip \
 && rm -rf /var/lib/apt/lists/*

COPY download-assets.sh /tmp/download-assets.sh
WORKDIR /out
RUN sh /tmp/download-assets.sh "$TARGETARCH" "$CLIPROXYAPI_VERSION" "$AGY_VERSION" "$CLIPROXY_ANTIGRAVITY_VERSION" "$PII_FILTER_VERSION"

FROM eceasy/cli-proxy-api:${CLIPROXYAPI_VERSION}

ARG AGY_VERSION
ENV AGY_CLI_DISABLE_AUTO_UPDATE=true

COPY --from=downloads /out/agy /usr/local/bin/agy
COPY --from=downloads /out/plugins/ /CLIProxyAPI/plugins/
COPY --from=downloads /out/licenses/ /usr/share/licenses/aicliproxy/

RUN test "$(agy --version)" = "$AGY_VERSION"
