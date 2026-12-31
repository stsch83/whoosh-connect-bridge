FROM python:3.12-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# The upstream sources are checked out by CI into ./src (pinned to the
# latest tusharpandey13/whoosh-connect commit at build time).
COPY src/ /app/

RUN pip install --no-cache-dir .

CMD ["whoosh-connect", "run"]
