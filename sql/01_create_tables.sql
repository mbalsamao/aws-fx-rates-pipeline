CREATE TABLE IF NOT EXISTS fx_rates (
    id SERIAL PRIMARY KEY,
    rate_date DATE NOT NULL,
    base_currency VARCHAR(3) NOT NULL,
    target_currency VARCHAR(3) NOT NULL,
    rate NUMERIC(14, 6) NOT NULL,
    source VARCHAR(50) NOT NULL DEFAULT 'frankfurter',
    ingested_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_fx_rate_daily UNIQUE (rate_date, base_currency, target_currency)
);

CREATE INDEX IF NOT EXISTS idx_fx_rates_target_date
    ON fx_rates (target_currency, rate_date DESC);
