FROM ghcr.io/containerbase/base:15.1.14@sha256:d4d52db0ec0d7e85851baea72f529e9db1e3b4fc5fa60386bc100ba3ba1a69c2

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
