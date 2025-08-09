-- Minimal schema for MVP
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE TABLE funds (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name text NOT NULL,
    base_currency text NOT NULL DEFAULT 'USD',
    created_at timestamptz DEFAULT now()
);

CREATE TABLE investors (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name text NOT NULL,
    email text,
    created_at timestamptz DEFAULT now()
);

CREATE TABLE trades (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    fund_id uuid REFERENCES funds(id),
    trade_date date,
    security_type text,
    symbol text,
    quantity numeric,
    price numeric,
    trade_side text,
    created_at timestamptz DEFAULT now()
);

CREATE TABLE cash_ledger (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    fund_id uuid REFERENCES funds(id),
    ledger_date date,
    amount numeric,
    currency text,
    type text,
    investor_id uuid,
    reference text,
    created_at timestamptz DEFAULT now()
);

CREATE TABLE nav_runs (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    fund_id uuid REFERENCES funds(id),
    as_of_date date,
    total_assets numeric,
    total_liabilities numeric,
    nav numeric,
    nav_per_share numeric,
    created_at timestamptz DEFAULT now()
);
