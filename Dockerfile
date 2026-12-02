FROM ghcr.io/containerbase/base:15.1.6@sha256:930add9874c0f1b71b20b82c6d65f34dc3697e00111ac43f5601d46645feee81

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
