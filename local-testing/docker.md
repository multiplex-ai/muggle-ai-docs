# Run Muggle Works in Docker

Build a Linux Docker image that runs the full Muggle Works with Studio headless, so any MCP client or agent, on your machine or in CI, uses every Muggle tool from inside the container.

## On This Page

| Section | Description |
| :------ | :---------- |
| [Prerequisites](#prerequisites) | What you need before starting |
| [Files](#files) | The three files to download |
| [Build the Image](#build-the-image) | Build it with the works release you want |
| [Container Flags](#container-flags) | The security profile and shared memory Studio needs |
| [Connect an MCP Client](#connect-an-mcp-client) | The server entry any client takes |
| [Run an Agent Headless](#run-an-agent-headless) | An agent CLI driving the container from a script |
| [GitHub Actions](#github-actions) | A CI job that runs a prompt against the container |
| [Costs and Results](#costs-and-results) | What a run bills and where it appears |
| [Troubleshooting](#troubleshooting) | The two known failures |

## Prerequisites

| Requirement | Details |
| :---------- | :------ |
| **Host** | x64 Linux with Docker. arm64 is not supported. |
| **Muggle project** | A project with the use cases or recorded tests you want to run |
| **API key** | A dedicated Muggle AI API key for the container. Create one with `muggle login --key-name docker-ci` or from the dashboard. |
| **Muggle Works** | 5.39.1 or newer. Older releases do not sign in from `MUGGLE_API_KEY`. |

## Files

Download all three into one directory, the Docker build context:

| File | Purpose |
| :--- | :------ |
| [`Dockerfile`](https://github.com/multiplex-ai/muggle-ai-docs/blob/main/local-testing/docker/Dockerfile) | Ubuntu 24.04 with Studio's system libraries, Node 22, a non-root `studio` user and Muggle Works |
| [`entrypoint.sh`](https://github.com/multiplex-ai/muggle-ai-docs/blob/main/local-testing/docker/entrypoint.sh) | Starts what a desktop session would: an X display, a D-Bus session and an unlocked keyring, then runs the command |
| [`seccomp-chromium.json`](https://github.com/multiplex-ai/muggle-ai-docs/blob/main/local-testing/docker/seccomp-chromium.json) | Docker's default security profile plus the namespace calls Chromium's sandbox needs |

```bash
base=https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/local-testing/docker
mkdir muggle-docker && cd muggle-docker
for file in Dockerfile entrypoint.sh seccomp-chromium.json; do curl -fsSLO "$base/$file"; done
```

These are the files Muggle's own CI builds and runs, so they track what passes there.

## Build the Image

```bash
docker build -t muggle-works --build-arg MUGGLE_WORKS_VERSION=5.39.1 .
```

The works install downloads the Studio release that works version pins and verifies its signature, so a tampered download fails the build. Pin `MUGGLE_WORKS_VERSION` to a release so your image rebuilds the same way.

To add your own tools, such as an agent CLI or your app's dependencies, start another Dockerfile with `FROM muggle-works`.

## Container Flags

Every `docker run` of the image needs two flags:

| Flag | Why |
| :--- | :-- |
| `--security-opt seccomp=seccomp-chromium.json` | Chromium's sandbox creates namespaces, which Docker's default profile blocks. `--cap-add=SYS_ADMIN` also works but grants far more. |
| `--shm-size=2g` | Chromium keeps rendered pages in shared memory; Docker's 64 MB default crashes tabs. |

Pass the API key as `-e MUGGLE_API_KEY`, which copies it from your environment. Never write it into the Dockerfile or an image layer.

## Connect an MCP Client

The image's default command is `muggle serve`, the Muggle Works MCP server over stdio. Any MCP client, such as Claude Code, Cursor or Codex, or your own, starts the container as its server:

```json
{
  "mcpServers": {
    "muggle": {
      "command": "docker",
      "args": [
        "run", "-i", "--rm",
        "--security-opt", "seccomp=/absolute/path/to/seccomp-chromium.json",
        "--shm-size=2g",
        "-e", "MUGGLE_API_KEY",
        "muggle-works"
      ],
      "env": { "MUGGLE_API_KEY": "mai_sk_..." }
    }
  }
}
```

The client then sees every Muggle tool, the same as with a local install: project and use-case tools, test generation, replays, run results and bug reports. Local tools start Studio inside the container on demand. `-i` keeps stdin open for the MCP messages; give the profile as an absolute path because the client may start Docker from any directory.

To reach an app running on the host, use `--add-host=host.docker.internal:host-gateway` and address the app as `http://host.docker.internal:<port>`.

## Run an Agent Headless

An agent CLI can drive the container from a script with no person present. With Claude Code on the host, save the server entry above as `muggle-mcp.json`, with the key left to the environment, and run a prompt:

```bash
export MUGGLE_API_KEY=mai_sk_...
export ANTHROPIC_API_KEY=sk-ant-...
claude -p "Use the muggle tools to replay every recorded test in project <project-id>, publish each run, and report each result." \
  --mcp-config muggle-mcp.json \
  --allowedTools "mcp__muggle"
```

Any agent that reads an MCP server entry works the same way.

## GitHub Actions

```yaml
jobs:
  muggle:
    runs-on: ubuntu-latest
    steps:
      - name: Download the Muggle Docker files
        run: |
          base=https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/local-testing/docker
          for file in Dockerfile entrypoint.sh seccomp-chromium.json; do curl -fsSLO "$base/$file"; done
      - name: Build the image
        run: docker build -t muggle-works --build-arg MUGGLE_WORKS_VERSION=5.39.1 .
      - name: Write the MCP server entry
        run: |
          cat > muggle-mcp.json <<EOF
          {"mcpServers":{"muggle":{"command":"docker","args":["run","-i","--rm","--security-opt","seccomp=$PWD/seccomp-chromium.json","--shm-size=2g","-e","MUGGLE_API_KEY","muggle-works"]}}}
          EOF
      - name: Run the tests through an agent
        env:
          MUGGLE_API_KEY: ${{ secrets.MUGGLE_API_KEY }}
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          npm install --global @anthropic-ai/claude-code
          claude -p "Use the muggle tools to replay every recorded test in project <project-id>, publish each run, and report each result." \
            --mcp-config muggle-mcp.json --allowedTools "mcp__muggle"
```

Store `MUGGLE_API_KEY` as a repository secret. GitHub masks it in logs.

## Costs and Results

A run in the container is a local run: it bills your organization's token wallet as a run on your own machine does, unless you set a different [model source](model-sources.md). A run's steps and screenshots reach the project in the Muggle dashboard when they are published with the `muggle-remote-local-run-upload` tool, so ask your agent to publish each run. When the container exits, its local run data is gone; mount a volume at `/home/studio/.muggle-ai` to keep it.

## Troubleshooting

| Symptom | Cause | Fix |
| :------ | :---- | :-- |
| Studio exits at start with code 133, a crash in Chromium's sandbox | Docker's default security profile blocks Chromium's sandbox | Run with `--security-opt seccomp=seccomp-chromium.json` |
| Every Muggle tool fails with `Missing authentication` | The image's works release is older than 5.39.1 and does not read `MUGGLE_API_KEY` | Rebuild with `--build-arg MUGGLE_WORKS_VERSION=5.39.1` or newer |
| Pages crash or go blank mid-run | Shared memory is Docker's 64 MB default | Run with `--shm-size=2g` |
| The client lists no Muggle tools | The container was started without `-i`, so stdin closed | Add `-i` to the `docker run` arguments |
