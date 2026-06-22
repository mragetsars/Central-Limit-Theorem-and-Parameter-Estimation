PYTHON ?= python3
VERIFY_DIR ?= /tmp/ca3_notebook_verify

.PHONY: install notebook verify clean

install:
	$(PYTHON) -m pip install -r requirements.txt

notebook:
	jupyter notebook notebooks

verify:
	mkdir -p $(VERIFY_DIR)
	jupyter nbconvert --execute --to notebook --output-dir $(VERIFY_DIR) --ExecutePreprocessor.timeout=300 notebooks/MSE.ipynb notebooks/Q1.ipynb notebooks/Q3.ipynb

clean:
	find . -type d -name "__pycache__" -prune -exec rm -rf {} +
	find . -type d -name ".ipynb_checkpoints" -prune -exec rm -rf {} +
	rm -rf $(VERIFY_DIR)
