# ⚡ Flash Loan Arbitrage Dashboard

A comprehensive multi-chain arbitrage tracking and simulation platform built with **Flutter** (frontend), **Python** (backend), and **Supabase** (database). Monitor Aave V3 markets across all networks in real-time and simulate flash loan arbitrage opportunities without executing actual trades.

## 🎯 Project Overview

The Flash Loan Arbitrage Dashboard enables users to:
- **Monitor** Aave V3 price discrepancies across 10+ blockchain networks
- **Detect** profitable arbitrage opportunities automatically
- **Simulate** flash loan execution without real transactions
- **Track** historical performance and profitability metrics
- **Visualize** real-time price movements and market analytics

**Key Features:**
- ✅ No real transactions - simulation only
- ✅ Multi-chain support (Ethereum, Optimism, Arbitrum, Polygon, Avalanche, and more)
- ✅ Real-time price updates via Supabase
- ✅ Automated arbitrage detection engine
- ✅ Flash loan simulator with realistic cost calculations
- ✅ Beautiful Flutter UI with dark/light themes

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────┐
│            Flutter Frontend Dashboard               │
│  (iOS/Android/Web - Real-time UI Updates)           │
└─────────────┬───────────────────────────────────────┘
              │ REST API + WebSocket (Supabase)
              ▼
┌─────────────────────────────────────────────────────┐
│      Supabase PostgreSQL + Real-time Engine         │
│  (price_snapshots, arbitrage_opportunities,etc)     │
└─────────────┬───────────────────────────────────────┘
              │ Reads/Writes from
              ▼
┌─────────────────────────────────────────────────────┐
│         Python Backend Services                      │
│  ├─ Price Fetcher (multi-chain Web3.py)            │
│  ├─ Arbitrage Detector (cross-chain opportunity)   │
│  ├─ Flash Loan Simulator (profitability engine)    │
│  └─ Market Analyzer (historical data)              │
└─────────────┬───────────────────────────────────────┘
              │ READ-ONLY Calls (eth_call)
              ▼
┌─────────────────────────────────────────────────────┐
│    Aave V3 Contracts (All Networks)                 │
│  ├─ Pool (lending/borrowing logic)                 │
│  ├─ UiPoolDataProviderV3 (formatted data)          │
│  ├─ AaveOracle (asset prices)                      │
│  └─ Flash Loan Mechanism                           │
└─────────────────────────────────────────────────────┘
```

---

## 🛠️ Tech Stack

### Frontend
- **Framework**: Flutter 3.x
- **State Management**: Provider
- **Charts**: FL Chart
- **Blockchain**: Web3dart (read-only)
- **Database**: Supabase Flutter SDK
- **UI**: Material Design 3

### Backend
- **Language**: Python 3.9+
- **Blockchain**: Web3.py
- **Database**: Supabase (PostgreSQL)
- **API Framework**: FastAPI (optional)
- **HTTP Client**: aiohttp
- **Config**: python-dotenv

### Database (Supabase)
- **Type**: PostgreSQL with Real-time Subscriptions
- **Features**: Row Level Security, Automated Backups
- **Subscriptions**: Real-time price updates and opportunity alerts

### Blockchain Data Sources
- **RPC Endpoints**: Infura, Alchemy, or public RPCs
- **Aave Contracts**: Pool, AaveOracle, UiPoolDataProviderV3
- **Networks**: Ethereum, Optimism, Arbitrum, Polygon, Avalanche, Fantom, Base, Metis, Gnosis, BNB Chain, Scroll

---

## 📋 Supported Networks

| Network | Chain ID | Status | Pool Address |
|---------|----------|--------|--------------|
| Ethereum | 1 | ✅ Active | [Pool](https://etherscan.io/address/0x7d2768dE32b0b80b7a3454c06BdAc94A69DDc7A9) |
| Optimism | 10 | ✅ Active | [Pool](https://optimistic.etherscan.io/address/0x794a61358D6845594F94dc1DB02A252b5b4814aD) |
| Arbitrum | 42161 | ✅ Active | [Pool](https://arbiscan.io/address/0x794a61358D6845594F94dc1DB02A252b5b4814aD) |
| Polygon | 137 | ✅ Active | [Pool](https://polygonscan.com/address/0x794a61358D6845594F94dc1DB02A252b5b4814aD) |
| Avalanche | 43114 | ✅ Active | [Pool](https://snowtrace.io/address/0x794a61358D6845594F94dc1DB02A252b5b4814aD) |
| Base | 8453 | ✅ Active | [Pool](https://basescan.org/address/0x794a61358D6845594F94dc1DB02A252b5b4814aD) |
| *More available* | - | ℹ️ Check Aave Docs | - |

---

## 🚀 Quick Start

### Prerequisites
- Python 3.9+
- Flutter 3.x
- Supabase account (free tier works)
- RPC endpoint credentials (Infura/Alchemy)
- Git

### Backend Setup

```bash
# Clone repository
git clone <repo-url>
cd flash-loan-arbitrage-dashboard

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Configure environment
cp .env.example .env
# Edit .env with:
# - SUPABASE_URL
# - SUPABASE_KEY
# - RPC_ENDPOINTS (per network)
# - ALCHEMY_KEY or INFURA_KEY

# Run services
python price_fetcher.py
python arbitrage_detector.py
python flash_loan_simulator.py
```

### Frontend Setup

```bash
# Navigate to flutter app
cd flutter_app

# Get dependencies
flutter pub get

# Configure Supabase credentials in lib/main.dart
# Edit SUPABASE_URL and SUPABASE_ANON_KEY

# Run app
flutter run
```

### Supabase Setup

```bash
# 1. Create new Supabase project at https://database.new
# 2. Get your URL and API key from Settings → API
# 3. Run initialization script:
python scripts/setup_supabase.py

# 4. This will create tables:
# - networks
# - price_snapshots
# - arbitrage_opportunities
# - flash_loan_simulations
# - network_configs
```

---

## 📁 Project Structure

```
flash-loan-arbitrage-dashboard/
│
├── backend/
│   ├── config/
│   │   ├── networks.json          # Network configurations & contract addresses
│   │   └── settings.py            # App settings
│   │
│   ├── services/
│   │   ├── price_fetcher.py       # Multi-chain price polling
│   │   ├── arbitrage_detector.py  # Opportunity detection engine
│   │   ├── flash_loan_simulator.py# Flash loan simulation logic
│   │   ├── supabase_client.py     # Database interface
│   │   └── blockchain_client.py   # Web3.py wrapper
│   │
│   ├── api/
│   │   ├── routes.py              # FastAPI endpoints (optional)
│   │   └── models.py              # Data models
│   │
│   ├── scripts/
│   │   └── setup_supabase.py      # Database initialization
│   │
│   ├── requirements.txt
│   ├── main.py                    # Entry point
│   └── .env.example
│
├── flutter_app/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── screens/
│   │   │   ├── dashboard.dart
│   │   │   ├── opportunities_feed.dart
│   │   │   ├── simulator.dart
│   │   │   ├── analytics.dart
│   │   │   └── network_overview.dart
│   │   │
│   │   ├── widgets/
│   │   │   ├── price_card.dart
│   │   │   ├── opportunity_tile.dart
│   │   │   └── chart_widget.dart
│   │   │
│   │   ├── services/
│   │   │   ├── supabase_service.dart
│   │   │   └── realtime_service.dart
│   │   │
│   │   └── models/
│   │       ├── opportunity.dart
│   │       ├── price_snapshot.dart
│   │       └── simulation_result.dart
│   │
│   ├── pubspec.yaml
│   └── README.md
│
├── database/
│   ├── migrations/
│   │   └── 001_initial_schema.sql
│   └── seed_data.sql
│
├── docs/
│   ├── ARCHITECTURE.md
│   ├── API_REFERENCE.md
│   ├── SETUP_GUIDE.md
│   └── AAVE_FLASH_LOANS.md
│
├── .gitignore
├── LICENSE
└── README.md
```

---

## 🔄 Data Flow

### Price Update Cycle
```
1. Price Fetcher polls Aave contracts every 30-60s
2. Fetches reserve data via UiPoolDataProviderV3
3. Gets asset prices from AaveOracle
4. Stores price_snapshots in Supabase
5. Triggers real-time subscriptions
6. Flutter UI updates automatically via WebSocket
```

### Arbitrage Detection Cycle
```
1. Arbitrage Detector reads latest price_snapshots
2. Compares prices across all network pairs
3. Calculates profit potential (price_diff * amount)
4. Deducts costs (flash fee 0.09% + gas + bridge fees)
5. Filters by minimum profitability threshold (>1%)
6. Inserts opportunities into arbitrage_opportunities table
7. Dashboard shows new opportunities in real-time
```

### Flash Loan Simulation
```
1. User selects opportunity from UI
2. Simulator fetches opportunity details
3. Simulates executeOperation() logic:
   a. Mock borrow on Network A
   b. Mock bridge to Network B
   c. Mock trade execution on Network B
   d. Calculate repayment (amount + 0.09% fee)
4. Calculate net profit = price_diff - all_costs
5. Store result in flash_loan_simulations table
6. Display breakdown in UI
```

---

## 📊 Database Schema

### Networks Table
```sql
networks:
- id (UUID, PK)
- name (text) - e.g., "Ethereum", "Optimism"
- chain_id (integer)
- pool_address (text)
- rpc_endpoint (text)
- is_active (boolean)
- created_at (timestamp)
```

### Price Snapshots Table
```sql
price_snapshots:
- id (UUID, PK)
- network_id (UUID, FK)
- asset_symbol (text) - e.g., "USDC", "ETH"
- price (numeric)
- liquidity (numeric)
- utilization_rate (numeric)
- timestamp (timestamp)
```

### Arbitrage Opportunities Table
```sql
arbitrage_opportunities:
- id (UUID, PK)
- source_network_id (UUID, FK)
- destination_network_id (UUID, FK)
- asset_symbol (text)
- buy_price (numeric)
- sell_price (numeric)
- price_difference_pct (numeric)
- potential_profit (numeric)
- is_profitable (boolean)
- profitability_score (numeric)
- created_at (timestamp)
- expires_at (timestamp)
```

### Flash Loan Simulations Table
```sql
flash_loan_simulations:
- id (UUID, PK)
- opportunity_id (UUID, FK)
- borrowed_amount (numeric)
- flash_fee (numeric)
- gas_cost (numeric)
- bridge_fee (numeric)
- slippage_loss (numeric)
- total_cost (numeric)
- gross_profit (numeric)
- net_profit (numeric)
- success (boolean)
- failure_reason (text)
- timestamp (timestamp)
```

---

## 🎯 Key Features

### 1. Multi-Chain Price Monitor
- Real-time price fetching from all Aave V3 networks
- Automatic updates every 30-60 seconds
- Historical price tracking
- Network liquidity visualization

### 2. Arbitrage Detection Engine
- Automated cross-chain opportunity detection
- Smart profitability filtering
- Cost consideration (gas, flash fee, bridge fees)
- Opportunity scoring and ranking

### 3. Flash Loan Simulator
- Realistic simulation of flash loan flow
- Cost breakdown:
  - Flash loan fee (0.09%)
  - Estimated gas costs per network
  - Bridge fees
  - Slippage estimation
- Success/failure prediction
- Historical simulation tracking

### 4. Analytics Dashboard
- Performance metrics and KPIs
- Historical profit charts
- Network-specific statistics
- Success rate analytics
- APY history visualization

### 5. Real-Time Updates
- Live price streaming via Supabase WebSocket
- Instant opportunity notifications
- Simulation status updates
- No manual refresh needed

---

## ⚙️ Configuration

### Environment Variables (.env)
```bash
# Supabase
SUPABASE_URL=https://xxxx.supabase.co
SUPABASE_KEY=eyJhbGc...
SUPABASE_SERVICE_ROLE_KEY=eyJhbGc...

# RPC Endpoints (use Infura, Alchemy, or public RPCs)
ETHEREUM_RPC=https://eth-mainnet.alchemyapi.io/v2/...
OPTIMISM_RPC=https://opt-mainnet.g.alchemy.com/v2/...
ARBITRUM_RPC=https://arb-mainnet.g.alchemy.com/v2/...
POLYGON_RPC=https://polygon-mainnet.g.alchemy.com/v2/...
AVALANCHE_RPC=https://avax-mainnet.g.alchemy.com/v2/...

# Price Fetcher Settings
PRICE_UPDATE_INTERVAL=60  # seconds
MIN_PROFITABILITY_THRESHOLD=1.0  # 1%

# Flash Loan Simulator
SLIPPAGE_TOLERANCE=0.5  # 0.5%
GAS_PRICE_MULTIPLIER=1.1  # 10% buffer
```

---

## 📈 Development Roadmap

### Phase 1: Foundation & Architecture ✅
- [x] Supabase database setup
- [x] Network and contract configuration
- [x] Database schema design

### Phase 2: Python Backend (In Progress)
- [x] Multi-chain price fetcher
- [ ] Arbitrage detection engine
- [ ] Flash loan simulator
- [ ] REST API endpoints
- [ ] Real-time database subscriptions

### Phase 3: Flutter Frontend (Planned)
- [ ] Dashboard UI
- [ ] Network overview
- [ ] Opportunities feed
- [ ] Simulator panel
- [ ] Analytics screens

### Phase 4: Testing & Optimization (Planned)
- [ ] Backend unit tests
- [ ] Integration testing
- [ ] Frontend UI testing
- [ ] Performance optimization
- [ ] Security audit

### Phase 5: Deployment (Planned)
- [ ] Docker containerization
- [ ] CI/CD pipeline setup
- [ ] Production deployment
- [ ] Monitoring & logging

---

## 📚 Documentation

- **[Architecture Details](docs/ARCHITECTURE.md)** - In-depth system design
- **[Setup Guide](docs/SETUP_GUIDE.md)** - Step-by-step installation
- **[API Reference](docs/API_REFERENCE.md)** - REST endpoint documentation
- **[Flash Loans Explained](docs/AAVE_FLASH_LOANS.md)** - Flash loan mechanics

---

## 🔐 Security Considerations

### ✅ Safety Measures
- **No Real Transactions**: All blockchain calls are READ-ONLY (eth_call)
- **No Private Keys**: Simulation only - never execute real trades
- **RLS Policies**: Supabase Row Level Security for data protection
- **Environment Secrets**: All sensitive data in .env (never committed)
- **Rate Limiting**: Implemented to respect RPC provider limits

### ⚠️ Important Notes
1. This is a **simulation and educational tool only**
2. **Never execute real flash loans** with this codebase
3. Real arbitrage would require smart contract development
4. Gas costs and bridge fees are estimated - actual costs may vary

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit changes: `git commit -m 'Add amazing feature'`
4. Push to branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 📞 Support & Resources

### Official Documentation
- [Aave V3 Documentation](https://docs.aave.com/developers)
- [Aave Flash Loans](https://docs.aave.com/developers/guides/flash-loans)
- [Supabase Documentation](https://supabase.com/docs)
- [Flutter Documentation](https://flutter.dev/docs)
- [Web3.py Documentation](https://web3py.readthedocs.io)

### Community
- [Aave Discord](https://discord.gg/aave)
- [Ethereum Stack Exchange](https://ethereum.stackexchange.com)
- [FlutterDev Community](https://flutter.dev/community)

---

## 🎓 Educational Purpose

This project is designed for **educational and research purposes** to understand:
- How Aave V3 markets work across multiple chains
- Flash loan mechanics and simulations
- Cross-chain arbitrage detection algorithms
- Real-time blockchain data monitoring
- Multi-tier architecture with Flutter/Python/Supabase

**Always remember**: Never execute real transactions without thorough testing and security audits!

---

**Built with ⚡ by Raf3-Tech**

Last Updated: 2025-11-11
