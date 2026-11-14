# pi-llama-docker

A contained runtime for running pi insider a docker container while simultaneously spinning up llama.cpp.

## Usage

```
pld [pi args...] [-- llama args...]
pld stop
pld status
```

- `pld` starts the llama.cpp router if needed, then runs pi with the args
  before `--`.
- Args after `--` are appended to the `llama serve` command line after the
  built-in flags, so they can override the defaults:

```
pld -- -ngl 32 -c 8192
```

- `pld stop` stops the router started by pld; `pld status` shows router
  health and loaded models.