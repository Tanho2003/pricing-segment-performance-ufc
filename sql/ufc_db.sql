-- =========================================================
-- Schema: UFC Pricing & Segment Performance Dataset
-- Purpose: Store cleaned fight-level records with pre-fight
--          pricing and outcome fields for descriptive analysis
-- Author: Tan Ho
-- =========================================================

DROP TABLE IF EXISTS fact_market_pricing;

CREATE TABLE fact_market_pricing (
    fight_id              SERIAL PRIMARY KEY,

    -- Event metadata
    event_date            DATE,
    year                  INT,
    weight_class          TEXT,
    gender                TEXT,

    -- Bout context
    title_bout             BOOLEAN,
    method_simplified      TEXT,     -- e.g., 'KO/TKO', 'SUB', 'DEC'
    winner                 TEXT,     -- 'Red' or 'Blue'

    -- Fighter identifiers
    red_fighter            TEXT,
    blue_fighter           TEXT,

    -- Pre-fight pricing (American format)
    red_odds               NUMERIC,
    blue_odds              NUMERIC,

    -- Prop pricing (if available)
    rko_odds               NUMERIC,
    bko_odds               NUMERIC,

    -- Derived decimal prices
    red_decimal_price      NUMERIC,
    blue_decimal_price     NUMERIC,

    -- Stake model outputs (per 100 unit stake)
    favorite_profit        NUMERIC,
    underdog_profit        NUMERIC,

    -- QA / pipeline fields
    source_file            TEXT,
    load_timestamp         TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================================
-- Indexes (for segmentation + filtering performance)
-- =========================================================

CREATE INDEX idx_fact_market_pricing_event_date
    ON fact_market_pricing (event_date);

CREATE INDEX idx_fact_market_pricing_weight_class
    ON fact_market_pricing (weight_class);

CREATE INDEX idx_fact_market_pricing_method
    ON fact_market_pricing (method_simplified);

CREATE INDEX idx_fact_market_pricing_title_bout
    ON fact_market_pricing (title_bout);

CREATE INDEX idx_fact_market_pricing_year
    ON fact_market_pricing (year);

CREATE INDEX idx_fact_market_pricing_winner
    ON fact_market_pricing (winner);

-- =========================================================
-- End of schema
-- =========================================================
