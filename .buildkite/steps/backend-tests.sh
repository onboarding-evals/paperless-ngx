#!/usr/bin/env bash
# Backend tests (rank 4): the project's main pytest suite (mirrors ci-backend.yml "test").
# Needs the integration services from docker-compose.ci-test.yml (Gotenberg, Tika,
# Greenmail, nginx). They are started on the host here; the test runner then runs in a
# python:3.12 container sharing the host network so it reaches the services on localhost.
set -euo pipefail

COMPOSE_FILE="docker/compose/docker-compose.ci-test.yml"

cleanup() {
	docker compose --file "${COMPOSE_FILE}" logs || true
	docker compose --file "${COMPOSE_FILE}" down || true
}
trap cleanup EXIT

docker compose --file "${COMPOSE_FILE}" pull --quiet
docker compose --file "${COMPOSE_FILE}" up --detach

# Debian 13 (trixie) base: its Ghostscript is newer than 10.02.0, which ocrmypdf requires
# (Debian 12/bookworm ships gs 10.0.0, which ocrmypdf rejects for the OCR/archive tests).
docker run --rm --network host \
	--volume "${PWD}:/workdir" \
	--workdir /workdir \
	python:3.12-trixie \
	bash .buildkite/steps/backend-tests-incontainer.sh
