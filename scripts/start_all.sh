#!/usr/bin/env bash
set -euo pipefail

if [ ! -f "config.env" ]; then
  echo "Erro: config.env não encontrado."
  exit 1
fi

source config.env

echo "Iniciando instância RDS ($RDS_INSTANCE_ID)..."
aws rds start-db-instance \
  --db-instance-identifier "$RDS_INSTANCE_ID" \
  --region "$AWS_REGION" \
  >/dev/null 2>&1 || echo "Aviso: RDS já está iniciando/ativo ou não foi criado ainda."

echo "RDS acionado. Aguarde alguns minutos até o status ficar 'available'."
