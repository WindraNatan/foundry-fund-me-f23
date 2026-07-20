# Foundry Fund Me

A simple Ethereum crowdfunding smart contract project built as part of the [Cyfrin Updraft](https://updraft.cyfrin.io/) — **Foundry Fundamentals** course.

## About

The `FundMe` contract allows anyone to fund it with ETH (minimum $5 USD), while only the owner can withdraw the funds. ETH/USD pricing is fetched in real-time from a **Chainlink Price Feed**.

## Features

- ✅ Funding with a $5 USD minimum (via Chainlink Price Feed)
- ✅ Owner-only withdrawals (`onlyOwner` modifier)
- ✅ Gas-optimized withdraw (`cheaperWithdraw`)
- ✅ Auto network detection (Sepolia, Mainnet, local Anvil) via `HelperConfig`
- ✅ Deploy & interaction scripts
- ✅ Unit tests & Integration tests (~89% coverage)

## Project Structure

```
foundry-fund-me-f23/
├── src/
│   ├── FundMe.sol              # Main contract
│   └── PriceConverter.sol      # ETH/USD conversion library
├── script/
│   ├── DeployFundMe.s.sol      # Deployment script
│   ├── HelperConfig.s.sol      # Per-network configuration
│   └── Interactions.s.sol      # Fund & withdraw scripts
└── test/
    ├── Unit/
    │   └── FundMeTest.t.sol
    └── Integration/
        └── InteractionsTest.t.sol
```

## Requirements

- [Git](https://git-scm.com/)
- [Foundry](https://getfoundry.sh/)

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

## Setup

```bash
git clone https://github.com/<your-username>/foundry-fund-me-f23
cd foundry-fund-me-f23
forge install
```

Create a `.env` file (see `.env.example`):
```
SEPOLIA_RPC_URL=https://...
ETHERSCAN_API_KEY=...
```

Store your private key securely using a keystore (not in `.env`!):
```bash
cast wallet import <wallet-name> --interactive
```

## Usage

### Build
```bash
forge build
# or
make build
```

### Test
```bash
# Run all tests
forge test

# Run a specific test
forge test --match-test testWithdrawFromMultipleFunders -vvv

# Coverage report
forge coverage
```

### Deploy to Sepolia
```bash
make deploy-sepolia
```

### Run Locally (Anvil)
```bash
anvil
forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url http://localhost:8545 --account <wallet-name> --broadcast
```

## Concepts Covered

- Chainlink Price Feeds
- Foundry testing (unit & integration)
- Storage vs Memory (gas optimization)
- Deploy & interaction scripts with `forge script`
- Secure key management with `cast wallet`
- `HelperConfig` pattern for multi-network deployment
- Modifiers, Custom Errors, Immutable & Constant variables

## License

MIT