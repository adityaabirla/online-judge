PYTHON ?= python3.12
VENV   := .venv
BIN    := $(VENV)/bin

.PHONY: venv test clean

# Create the virtualenv and install the project (editable) with dev tools.
venv: $(BIN)/activate
$(BIN)/activate: pyproject.toml
	$(PYTHON) -m venv $(VENV)
	$(BIN)/pip install --quiet --upgrade pip
	$(BIN)/pip install --quiet -e '.[dev]'
	touch $(BIN)/activate

test: venv
	$(BIN)/pytest

clean:
	rm -rf $(VENV) .pytest_cache *.egg-info
	find . -name __pycache__ -type d -prune -exec rm -rf {} +
