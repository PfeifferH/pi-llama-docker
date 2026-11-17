# pi-llama-docker

A contained runtime for running pi inside a docker container while simultaneously spinning up llama.cpp.

## Usage

```
pld [pi args...] [-- llama args...]
pld stop
pld status
```

- `pld` starts the llama.cpp router if needed, then runs pi in a Docker
  container with the args before `--`. The container image is built
  automatically on first run from `Dockerfile` (override the tag with
  `PLD_IMAGE`); pi is pinned to match the locally installed version. The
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