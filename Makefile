# Makefile for Turkish Python Documentation
#
# Here is what you can do:
#
# - make  # Build an HTML version locally (needs uv and git)
# - make htmlview  # Build it and open it in a browser
# - make todo  # List remaining files and show current progress
# - make fuzzy  # List files with fuzzy strings
# - make wrap  # Rewrap modified files
# - make sphinx-lint  # Check reST syntax with the same rules as prek
# - make verifs  # Run all prek checks
# - make clean  # Remove build artifacts
#
# Tools come from `uv sync` (pyproject.toml); the build installs CPython's
# Doc/requirements.txt for the checked-out commit through `uv run`.

# Configuration

# The CPYTHON_CURRENT_COMMIT is the commit, in the cpython repository,
# from which we generated our po files.  We use it here so when we
# test build, we're building with the .rst files that generated our
# .po files.

CPYTHON_CURRENT_COMMIT := 151f6bb74241c52c188d6f28a7327d978b182b0d
LANGUAGE := tr
BRANCH := 3.15

EXCLUDED := \
	whatsnew/2.?.po \
	whatsnew/3.?.po \
	whatsnew/3.10.po

# Internal variables

UPSTREAM := https://github.com/python/cpython

MODE := html
JOBS := auto
ADDITIONAL_ARGS := --keep-going --color
SPHINXERRORHANDLING = -W

# Detect OS

ifeq '$(findstring ;,$(PATH))' ';'
    detected_OS := Windows
else
    detected_OS := $(shell uname 2>/dev/null || echo Unknown)
    detected_OS := $(patsubst CYGWIN%,Cygwin,$(detected_OS))
    detected_OS := $(patsubst MSYS%,MSYS,$(detected_OS))
    detected_OS := $(patsubst MINGW%,MSYS,$(detected_OS))
endif

ifeq ($(detected_OS),Darwin)        # Mac OS X
    CP_CMD := gcp                   # accessible with `brew install coreutils` or `brew upgrade coreutils`
else
    CP_CMD := cp
endif

.PHONY: all
all: ensure_prerequisites
	git -C venv/cpython checkout $(CPYTHON_CURRENT_COMMIT) || (git -C venv/cpython fetch && git -C venv/cpython checkout $(CPYTHON_CURRENT_COMMIT))
	mkdir -p locales/$(LANGUAGE)/LC_MESSAGES/
	$(CP_CMD) -u --parents *.po */*.po locales/$(LANGUAGE)/LC_MESSAGES/
	uv run --no-project --with-requirements venv/cpython/Doc/requirements.txt \
	$(MAKE) -C venv/cpython/Doc/ \
	  JOBS='$(JOBS)'             \
	  SPHINXOPTS='-D locale_dirs=$(abspath locales) \
	  -D language=$(LANGUAGE)           \
	  -D gettext_compact=0              \
	  -D latex_engine=xelatex           \
	  -D latex_elements.inputenc=       \
	  -D latex_elements.fontenc=        \
	  $(ADDITIONAL_ARGS)'               \
	  SPHINXERRORHANDLING=$(SPHINXERRORHANDLING) \
	  $(MODE)
	@echo "Build success, open file://$(abspath venv/cpython/)/Doc/build/html/index.html or run 'make htmlview' to see them."


# We clone cpython/ inside venv/ because venv/ is the only directory
# excluded by cpython' Sphinx configuration.
venv/cpython/.git/HEAD:
	git clone https://github.com/python/cpython venv/cpython


.PHONY: ensure_prerequisites
ensure_prerequisites: venv/cpython/.git/HEAD
	@if ! uv --version >/dev/null 2>&1; then \
	    echo "uv is missing, see https://docs.astral.sh/uv/getting-started/installation/"; \
	    exit 1; \
	fi

.PHONY: htmlview
htmlview: MODE=htmlview
htmlview: all

.PHONY: todo
todo: ensure_prerequisites
	uv run potodo --exclude venv .venv $(EXCLUDED)

.PHONY: fuzzy
fuzzy: ensure_prerequisites
	uv run potodo -f --exclude venv .venv $(EXCLUDED)

.PHONY: wrap
wrap:
	@echo "Re wrapping modified files"
	uv run powrap -m

.PHONY: sphinx-lint
sphinx-lint:
	uv run prek run sphinx-lint --all-files

.PHONY: verifs
verifs:
	uv run prek run --all-files

.PHONY: clean
clean:
	@echo "Cleaning *.mo"
	rm -rf locales/$(LANGUAGE)/LC_MESSAGES/
	find -name '*.mo' -delete
	@echo "Cleaning build directory"
	$(MAKE) -C venv/cpython/Doc/ clean
