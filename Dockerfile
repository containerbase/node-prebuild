FROM ghcr.io/containerbase/base:15.1.11@sha256:c646aa91e6b5414e26d9480a04388c3a8fbe4e8bb773c4bf73de8131e518fc0a

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
