# Explorer documentation

Sphinx sources for the ORTHOPUS Explorer documentation (hardware, firmware, software and user interface(s)).

## Building the docs

### With the devcontainer (VS Code)

Open the folder in VS Code and run **Dev Containers: Reopen in Container**. Then, inside the container:

```bash
make html      # one-off build
make preview  # live preview, rebuilds on every change
```

The live preview is forwarded to <http://localhost:8000> (override with `make preview PORT=8080`).

### With Docker

```bash
docker run --rm -u $(id -u):$(id -g) -v "$PWD:/docs" ghcr.io/orthopus-explorer/explorer_docs:latest
```

The image is built by CI from the `Dockerfile` on every change to it on `master`.
If the package is private, log in first with `docker login ghcr.io` (GitHub username + a token with `read:packages`).
To test changes to the `Dockerfile` itself, build it locally: `docker build -t explorer-docs .`

The HTML output is written to `build/html/`.

### Locally

```bash
python3 -m venv .venv && . .venv/bin/activate
pip install -r requirements.txt
make html      # or: make preview
```

Run `make help` to list the other Sphinx targets (`clean`, `latexpdf`, ...).

## Deployment

Every push to `master` installs `requirements.txt`, builds the docs, keeps the HTML as a workflow artifact for 30 days, and uploads it to the FTP behind docs.explorer.orthopus.com.
