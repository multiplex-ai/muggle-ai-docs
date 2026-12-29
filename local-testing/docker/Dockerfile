FROM ubuntu:24.04

ARG MUGGLE_WORKS_VERSION=5.39.1
ARG NODE_MAJOR=22
# Empty keeps the release's own backend (production for npm latest); staging selects the staging backend and Studio stream.
ARG MUGGLE_MCP_PROMPT_SERVICE_TARGET=

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates curl gnupg unzip procps \
      xvfb xauth x11-utils imagemagick \
      dbus dbus-x11 gnome-keyring libsecret-1-0 libsecret-tools \
      libgtk-3-0t64 libnss3 libgbm1 libasound2t64 libxss1 libxtst6 libdrm2 \
      libxkbcommon0 libatk-bridge2.0-0t64 libcups2t64 libxcomposite1 libxdamage1 \
      libxrandr2 libpango-1.0-0 libcairo2 fonts-liberation fonts-noto-color-emoji \
    && curl -fsSL "https://deb.nodesource.com/setup_${NODE_MAJOR}.x" | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --shell /bin/bash studio
USER studio
WORKDIR /home/studio

# A user-owned npm prefix lets the global install run without root, as on a developer machine.
ENV NPM_CONFIG_PREFIX=/home/studio/.npm-global
ENV PATH=/home/studio/.npm-global/bin:$PATH
ENV MUGGLE_MCP_PROMPT_SERVICE_TARGET=${MUGGLE_MCP_PROMPT_SERVICE_TARGET}

# The postinstall downloads Studio and verifies its Sigstore bundle, so a tampered build fails the image build.
RUN npm install --global "@muggleai/works@${MUGGLE_WORKS_VERSION}" \
    && cat /home/studio/.muggle-ai/postinstall.log

COPY --chown=studio:studio --chmod=755 entrypoint.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["muggle", "serve"]
