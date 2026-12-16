install:
	pip install --upgrade pip &&\
		pip install -r requirements.txt

format:	
	black *.py 

train:
	python train.py
eval:
	echo "## Model Metrics" > report.md
	cat ./Results/metrics.txt >> report.md
	printf "\n## Confusion Matrix Plot\n" >> report.md
	echo "![Confusion Matrix]($${PLOT_URL:-./Results/model_results.png})" >> report.md
	cml comment create --publish=false report.md
