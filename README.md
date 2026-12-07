# Foundry Fund Me

Practice project from the Cyfrin Updraft "Foundry Fundamentals" course.

`FundMe` takes ETH funding, requires at least $5 worth using a Chainlink ETH/USD price feed, and lets the owner withdraw everything. `HelperConfig` picks the right feed address for Sepolia, mainnet, or a local Anvil chain, deploying a mock feed when there is none.

```bash
forge build
forge test
```

Deployment needs a `.env` with `SEPOLIA_RPC_URL` and `ETHERSCAN_API_KEY`, plus a keystore account imported with `cast wallet import`. The Makefile target assumes the account is named `test`:

```bash
make deploy-sepolia
```
