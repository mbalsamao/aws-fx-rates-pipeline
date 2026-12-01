#!/usr/bin/env bash
set -euo pipefail

if [ ! -f "config.env" ]; then
  echo "Erro: config.env não encontrado."
  exit 1
fi

source config.env

echo "Desabilitando agendamento no EventBridge Scheduler..."
aws scheduler update-schedule \
  --name "$SCHEDULE_NAME" \
  --region "$AWS_REGION" \
  --state DISABLED \
  --flexible-time-window '{"Mode":"OFF"}' \
  --schedule-expression "rate(1 day)" \
  --target "$(aws scheduler get-schedule --name "$SCHEDULE_NAME" --region "$AWS_REGION" --query 'Target' --output json)" \
  >/dev/null 2>&1 || echo "Aviso: schedule ainda não existe ou já está desabilitado."

echo "Parando instância RDS ($RDS_INSTANCE_ID)..."
aws rds stop-db-instance \
  --db-instance-identifier "$RDS_INSTANCE_ID" \
  --region "$AWS_REGION" \
  >/dev/null 2>&1 || echo "Aviso: RDS não encontrado ou já parado."

echo "Freio de mão acionado."
