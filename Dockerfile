FROM python:3.14-slim AS build
RUN pip install --no-cache-dir hatch
WORKDIR /app
COPY . .
RUN hatch build

FROM python:3.14-slim
WORKDIR /app
COPY --from=build /app/dist/meshtastic_prometheus_exporter*.whl /app
RUN pip install --no-cache-dir /app/meshtastic_prometheus_exporter*.whl
ENTRYPOINT ["meshtastic-prometheus-exporter"]
