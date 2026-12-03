FROM ghcr.io/containerbase/base:15.1.7@sha256:576ac9e89330d58414447e1979f3e937bf83e99a1f383081fa94f4c5f221592e

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
