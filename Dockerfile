FROM ghcr.io/containerbase/base:15.1.18@sha256:b52a6745a1c80fa16ed01fa0a9ff72073060d749c6e4047319a5eec61892e273

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
