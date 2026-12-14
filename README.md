# pi-llama-docker

A contained runtime for running pi inside a docker container against the
strata server (default) or the llama.cpp router.

## Foreword

This project is written with AI assistance as a proof of concept of how well local AI can work for basic scripting. Mostly, this is written using Qwen 3.8-27b and Qwen 4-35b-a3b. Use this at your own discretion.

If you are viewing this project on Github, then please not that this is a push mirror of my own locally-hosted Gitea instance [here](https://gitea.pfeifferjuhlin.se/hayden/pi-llama-docker).

## Usage

```
pld [--rebuild] [--mode strata|llama] [pi args...] [-- server args...]
pld stop
pld status
```

- `--mode` selects the backend service: `strata` (default) or `llama`. In
  strata mode, pi uses the strata provider configured in `~/.pi/agent`
  (`models.json` / `settings.json`) and talks to the strata server managed
  externally (`strata serve` / `strata runtime start`); pld starts no
  server, it only checks that the strata server is healthy before running
  pi. In llama mode, pld starts the llama.cpp router (`llama serve`) if
  needed, then runs pi with `LLAMA_BASE_URL` pointing at it.
- Args before `--` are passed through to pi. The container image is built
  automatically on first run from `Dockerfile` (override the tag with
  `PLD_IMAGE`); pi is pinned to match the locally installed version. Pass
  `--rebuild` to force a rebuild of the image even if it already exists,
  e.g. after editing the Dockerfile to bump the pi version. The
  current working directory is mounted at `/workspace` inside the container,
  and `~/.pi/agent` (pi's settings, auth, and sessions) is shared with the
  host, so the container's pi and a host-installed pi interoperate.
- Args after `--` are appended to the `llama serve` command line in llama
  mode after the built-in flags, so they can override the defaults:

```
pld --mode llama -- -ngl 32 -c 8192
```

  In strata mode they are ignored with a warning, since the strata server
  is managed externally.
- `pld stop` stops the router started by pld (llama mode only); `pld
  status` shows backend server health and loaded models.

## Environment variables

All optional:

| Variable       | Description                              | Default                          |
| -------------- | ---------------------------------------- | -------------------------------- |
| `PLD_HOST`     | bind address                             | `127.0.0.1`                      |
| `PLD_PORT`     | server port                              | `8080` (strata), `9931` (llama)  |
| `PLD_MODELS_DIR` | router model directory                 | `$HOME/models`                   |
| `PLD_HF_HUB`   | HF hub cache scanned for GGUFs         | `~/.cache/huggingface/hub`       |
| `PLD_NGL`      | GPU layer offload                      | `all`                            |
| `PLD_CTX`      | context size in tokens                 | `128000`                         |
| `PLD_STATE_DIR` | pid/log directory                     | `${XDG_CACHE_HOME:-~/.cache}/pld` |
| `PLD_IMAGE`    | docker image tag for pi                | `pi-llama-docker:latest`         |
