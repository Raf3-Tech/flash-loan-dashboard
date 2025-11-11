-- PostgreSQL Database Schema for Flash Loan Dashboard

-- Enable replication for real-time subscriptions
ALTER SYSTEM SET wal_level = logical;

-- Create networks table to store different blockchain networks
CREATE TABLE networks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    chain_id VARCHAR(100) NOT NULL,
    pool_address VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create price_snapshots table to store asset prices at specific times
CREATE TABLE price_snapshots (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    network_id UUID REFERENCES networks(id) ON DELETE CASCADE,
    asset_symbol VARCHAR(50) NOT NULL,
    price NUMERIC(20, 10) NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create arbitrage_opportunities table to track potential arbitrage
CREATE TABLE arbitrage_opportunities (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    source_network_id UUID REFERENCES networks(id) ON DELETE CASCADE,
    destination_network_id UUID REFERENCES networks(id) ON DELETE CASCADE,
    potential_profit NUMERIC(20, 10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create flash_loan_simulations table for loan simulations
CREATE TABLE flash_loan_simulations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    network_id UUID REFERENCES networks(id) ON DELETE CASCADE,
    asset_symbol VARCHAR(50) NOT NULL,
    principal_amount NUMERIC(20, 10) NOT NULL,
    fees NUMERIC(20, 10) NOT NULL,
    net_amount NUMERIC(20, 10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create network_configs table for storing contract addresses
CREATE TABLE network_configs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    network_id UUID REFERENCES networks(id) ON DELETE CASCADE,
    contract_name VARCHAR(100) NOT NULL,
    contract_address VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Add indexes for performance improvements
CREATE INDEX idx_networks_chain_id ON networks(chain_id);
CREATE INDEX idx_price_snapshots_network_id ON price_snapshots(network_id);
CREATE INDEX idx_arbitrage_source ON arbitrage_opportunities(source_network_id);
CREATE INDEX idx_arbitrage_destination ON arbitrage_opportunities(destination_network_id);
CREATE INDEX idx_flash_loan_simulations_network ON flash_loan_simulations(network_id);

-- Ensure timestamps are updated correctly
CREATE OR REPLACE FUNCTION update_timestamp()
RETURNS TRIGGER AS $${
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_networks_timestamp
BEFORE UPDATE ON networks
FOR EACH ROW
EXECUTE FUNCTION update_timestamp();

CREATE TRIGGER update_price_snapshots_timestamp
BEFORE UPDATE ON price_snapshots
FOR EACH ROW
EXECUTE FUNCTION update_timestamp();

CREATE TRIGGER update_arbitrage_opportunities_timestamp
BEFORE UPDATE ON arbitrage_opportunities
FOR EACH ROW
EXECUTE FUNCTION update_timestamp();

CREATE TRIGGER update_flash_loan_simulations_timestamp
BEFORE UPDATE ON flash_loan_simulations
FOR EACH ROW
EXECUTE FUNCTION update_timestamp();

CREATE TRIGGER update_network_configs_timestamp
BEFORE UPDATE ON network_configs
FOR EACH ROW
EXECUTE FUNCTION update_timestamp();

-- End of schema definition
