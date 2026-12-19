@echo off
setlocal
pushd "%~dp0.." || exit /b 1
if not exist "docker/docker-compose.yml" exit /b 2
docker compose -f docker/docker-compose.yml config --quiet || exit /b 1
popd
exit /b 0
