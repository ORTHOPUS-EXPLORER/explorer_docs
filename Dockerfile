FROM python:3.12-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends make git openssh-client \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /docs

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Default: build the HTML docs into /docs/build/html
CMD ["make", "html"]
