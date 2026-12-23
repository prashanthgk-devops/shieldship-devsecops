# Stage 1: Builder (installs dependencies in isolation)
FROM python:3.12-slim AS builder
WORKDIR /build
COPY app/requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# Stage 2: Hardened Runtime (minimal + non-root user)
FROM python:3.12-slim
WORKDIR /app

RUN useradd --create-home --uid 1001 appuser
COPY --from=builder /install /usr/local
COPY --chown=appuser:appuser app/ /app/

USER appuser
EXPOSE 5000

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:5000/health')" || exit 1

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", "main:app"]
