FROM ghcr.io/containerbase/base:15.1.3@sha256:003053cc1591ef00c0f948932efa85963be4b0e344053cbb51d3cf6f9225d67b

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
