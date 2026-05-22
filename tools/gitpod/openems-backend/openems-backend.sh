#!/bin/bash

# FELIX_CM_DIR can be overridden via environment variable to support
# different config sets (e.g. Docker vs gitpod) without rebuilding the image.
FELIX_CM_DIR="${FELIX_CM_DIR:-/opt/openems-backend/config.d}"

/usr/bin/java \
  -XX:+ExitOnOutOfMemoryError \
  -Dfelix.cm.dir="${FELIX_CM_DIR}" \
  -Djava.util.concurrent.ForkJoinPool.common.parallelism=100 \
  -jar /opt/openems-backend/openems-backend.jar
