FROM ghcr.io/containerbase/base:15.1.5@sha256:2f7a141c4907a727ef7b87e9441173bf45dc8ef66919e1ca0dc9bb811dfd3116

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
