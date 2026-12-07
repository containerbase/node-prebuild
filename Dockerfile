FROM ghcr.io/containerbase/base:15.1.16@sha256:c6224192d4c6b3f3c418ea17d37b0f4000672bddcf273fc3d9c0d99043b9e2c5

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
