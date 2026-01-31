FROM python:3.11-slim

LABEL org.opencontainers.image.licenses="MIT"

# Install graphviz
RUN apt-get update && apt-get install --no-install-recommends -y \
    graphviz \
    && rm -rf /var/lib/apt/lists/*

# Copy uv binaries
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /usr/local/bin/

# Create a non-privileged user
RUN useradd -m -u 1000 labuser

# Change user
# USER labuser

# Set up the working directory
WORKDIR /home/labuser/app

# Disable dev deps
ENV UV_NO_DEV=1

# Install dependencies
RUN --mount=type=cache,target=/home/labuser/.cache/uv \
    --mount=type=bind,source=uv.lock,target=uv.lock \
    --mount=type=bind,source=pyproject.toml,target=pyproject.toml \
    uv sync --locked --no-install-project

# Change user
# USER root

# Copy project to container default dir in base-notebook
COPY --chown=labuser:labuser . /home/labuser/app

# Change user
USER labuser

# Run jupyter lab
ENTRYPOINT ["uv", "run"]
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--no-browser"]
