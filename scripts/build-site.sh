#!/usr/bin/env bash
#
# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements.  See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership.  The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License.  You may obtain a copy of the License at
#
#   http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.

# Generates the pulsarctl command reference site into site/gen-pulsarctldocs/generators/build.
# goreleaser runs this before the build and packs that directory as pulsarctl-site-<version>.tar.gz.

set -euo pipefail

# The site renderer, pinned by digest.
BRODOCS_IMAGE="pwittrock/brodocs@sha256:89f82f15e17e7650ffa264861dba729ffacb0fbe9de6e06d8f6227e3171a9365"

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
GEN_DIR="${ROOT_DIR}/site/gen-pulsarctldocs/generators"

cd "${ROOT_DIR}"
rm -rf "${GEN_DIR}/includes" "${GEN_DIR}/build" "${GEN_DIR}/manifest.json"
mkdir -p "${GEN_DIR}/build"
go run site/gen-pulsarctldocs/main.go --pulsar-version v1_1
docker run --rm --platform linux/amd64 \
  -v "${GEN_DIR}/includes:/source" \
  -v "${GEN_DIR}/build:/build" \
  -v "${GEN_DIR}:/manifest" \
  "${BRODOCS_IMAGE}"
