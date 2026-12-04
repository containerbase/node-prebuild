FROM ghcr.io/containerbase/base:15.1.10@sha256:2d5b2a50b9df7535cb1bfac8cd4b16069e1dbf4260832590d7aa8e382ee8dc2c

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
