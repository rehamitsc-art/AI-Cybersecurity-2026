FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 CYBERPLATFORM_ROOT=/app
WORKDIR /app

RUN useradd --create-home --uid 10001 app
COPY pyproject.toml README.md ./
COPY src ./src
COPY KSA ./KSA
COPY GRC ./GRC
RUN pip install --no-cache-dir . gunicorn==23.0.0 && mkdir -p /app/data && chown app:app /app/data

USER app
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD python -c "import urllib.request;urllib.request.urlopen('http://127.0.0.1:8080/health')"
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "2", "cyberplatform.api.app:create_app()"]
