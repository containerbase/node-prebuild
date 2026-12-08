FROM ghcr.io/containerbase/base:15.1.19@sha256:c9e0ab46dd54d7284a777b80967a595feb74c1425eabf8e92aa66eb9af381f49

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
