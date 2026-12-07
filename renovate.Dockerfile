#-------------------------
# renovate rebuild trigger
# https://github.com/nodejs/release#release-schedule
#-------------------------

# makes lint happy
FROM scratch

# EOL: 2027-04
# renovate: datasource=github-releases packageName=nodejs/node
RUN install-tool node 22.23.5

# EOL: 2028-04
# renovate: datasource=github-releases packageName=nodejs/node
RUN install-tool node 24.23.0

# EOL: 2029-04
# renovate: datasource=github-releases packageName=nodejs/node
RUN install-tool node 26.14.0
