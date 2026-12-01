FROM ghcr.io/containerbase/base:15.1.2@sha256:2eb59855d323a61641a7880a14a3556670e899f05e9c63dbbf4a60b985987131

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
