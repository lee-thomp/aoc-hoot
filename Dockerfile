FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       guile-3.0-dev \
       guile-hoot \
       make \
       python3 \
       xsltproc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Makefile index.html day.js style.css ./
COPY aoc/ aoc/
COPY year-2026/ year-2026/
COPY tests/ tests/

RUN make all check

EXPOSE 8080

CMD ["python3", "-m", "http.server", "8080", "--bind", "0.0.0.0", "--directory", "/app/assets"]
