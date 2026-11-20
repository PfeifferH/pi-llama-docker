# pi-llama-docker

A contained runtime for running pi inside a docker container while simultaneously spinning up llama.cpp.

## Usage

```
pld [--rebuild] [pi args...] [-- llama args...]
pld stop
pld status
```

- `pld` starts the llama.cpp router if needed, then runs pi in a Docker
  container with the args before `--`. The container image is built
  automatically on first run from `Dockerfile` (override the tag with
  `PLD_IMAGE`); pi is pinned to match the locally installed version. Pass
  `--rebuild` to force a rebuild of the image even if it already exists,
  e.g. after editing the Dockerfile to bump the pi version. The
  current working directory is mounted at `/workspace` inside the container,
  and `~/.pi/agent` (pi's settings, auth, and sessions) is shared with the
  host, so the container's pi and a host-installed pi interoperate.
- Args after `--` are appended to the `llama serve` command line after the
  built-in flags, so they can override the defaults:

```
pld -- -ngl 32 -c 8192
```

- `pld stop` stops the router started by pld; `pld status` shows router
  health and loaded models.

## Environment variables

All optional:

| Variable       | Description                              | Default                          |
| -------------- | ---------------------------------------- | -------------------------------- |
| `PLD_HOST`     | bind address                             | `127.0.0.1`                      |
| `PLD_PORT`     | server port                              | `9931`                           |
| `PLD_MODELS_DIR` | router model directory                 | `$HOME/models`                   |
| `PLD_HF_HUB`   | HF hub cache scanned for GGUFs         | `~/.cache/huggingface/hub`       |
| `PLD_NGL`      | GPU layer offload                      | `all`                            |
| `PLD_CTX`      | context size in tokens                 | `128000`                         |
| `PLD_STATE_DIR` | pid/log directory                     | `${XDG_CACHE_HOME:-~/.cache}/pld` |
| `PLD_IMAGE`    | docker image tag for pi                | `pi-llama-docker:latest`         |