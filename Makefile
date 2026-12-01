SHELL := /bin/bash

init-env:
	cp -n config.env.example config.env || true
	chmod +x scripts/start_all.sh scripts/stop_all.sh

start:
	./scripts/start_all.sh

stop:
	./scripts/stop_all.sh

upload-glue:
	source config.env && aws s3 cp glue_jobs/ingest_transform_rates.py s3://$$S3_BUCKET_NAME/scripts/ingest_transform_rates.py --region $$AWS_REGION

run-glue:
	source config.env && aws glue start-job-run --job-name $$GLUE_JOB_NAME --region $$AWS_REGION

test-api:
	source config.env && curl -s "$$API_BASE_URL/health" && echo ""
