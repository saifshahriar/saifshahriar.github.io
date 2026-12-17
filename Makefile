SHELL = /bin/sh
PORT = 1313

.PHONY: serve build run

run:
	$(MAKE) serve & \
	${BROWSER} http://localhost:$(PORT)/ ; \
	wait

serve:
	@command -v hugo >/dev/null 2>&1 || { printf '%s\n' "hugo: command not found in PATH" >&2; exit 1; }
	@command -v sass >/dev/null 2>&1 || { printf '%s\n' "sass: command not found in PATH" >&2; exit 1; }
	hugo server --port $(PORT)

build:
	@command -v hugo >/dev/null 2>&1 || { printf '%s\n' "hugo: command not found in PATH" >&2; exit 1; }
	@command -v sass >/dev/null 2>&1 || { printf '%s\n' "sass: command not found in PATH" >&2; exit 1; }
	hugo --minify
