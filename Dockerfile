FROM ghcr.io/containerbase/base:15.1.1@sha256:ed7ec130559e108238a0e2bee40cc96c214f3f7638b8960aa531e1445f20a745

ARG APT_HTTP_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
