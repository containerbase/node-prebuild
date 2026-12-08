FROM ghcr.io/containerbase/base:15.1.17@sha256:5c4ee5348ce6f532313f78b54cb86181ad918c0e1fb4629d707c37eb51d6a069

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
