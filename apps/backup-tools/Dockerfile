# renovate: datasource=docker depName=docker.io/library/alpine
FROM docker.io/library/alpine:3.24

ARG TARGETPLATFORM
ARG VERSION_POSTGRES
ARG VERSION_MONGO
ARG VERSION_AGE

USER root
WORKDIR /app

# Client tools only - no servers. Pinned by the bake file, so a rebuild is
# reproducible and Renovate raises the pins instead of the image drifting
# underneath the CronJobs that use it.
#
# Why this image exists: the upstream postgres and mongo images do not ship
# `age`, and the backup CronJobs run as an unprivileged uid, so they cannot
# install it at runtime (apk add as uid 999 exits 99). Encrypting before the
# dump reaches the world-writable NFS share is not optional, so the tool has to
# be baked in.
#
# bash is here for `set -o pipefail`, not for syntax. `pg_dump | age` without
# pipefail hides a failed dump as a successfully written, tiny, valid-age
# archive - the pipeline exits with age's status, and age's status is fine.
#hadolint ignore=DL3018
RUN \
    apk add --no-cache \
        bash \
        ca-certificates \
        tzdata \
        age="${VERSION_AGE}" \
        postgresql18-client="${VERSION_POSTGRES}" \
        mongodb-tools="${VERSION_MONGO}"

USER nobody:nogroup

CMD ["--help"]
