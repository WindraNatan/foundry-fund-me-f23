-include .env

build:; forge build 

deploy-sepolia:
	forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url $(SEPOLIA_RPC_URL) --account test --sender 0x04e8f28626b7Ff2BaF7B25d5c6fF38e7fDb61283 --broadcast --verify --etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv