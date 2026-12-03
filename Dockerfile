FROM ghcr.io/containerbase/base:15.1.8@sha256:e85287fed1d87040b32d48e9dc2fd470b6f4104fc5ab79834ed6b486affedfdc

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
