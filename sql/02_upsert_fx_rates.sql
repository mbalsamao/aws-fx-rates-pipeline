INSERT INTO fx_rates (
    rate_date,
    base_currency,
    target_currency,
    rate,
    source,
    ingested_at
)
VALUES (
    DATE '2026-12-02',
    'USD',
    'BRL',
    5.973257,
    'frankfurter',
    NOW()
)
ON CONFLICT (rate_date, base_currency, target_currency)
DO UPDATE SET
    rate = EXCLUDED.rate,
    source = EXCLUDED.source,
    ingested_at = EXCLUDED.ingested_at;
