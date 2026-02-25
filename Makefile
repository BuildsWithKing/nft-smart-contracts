-include .env

.PHONY: all test clean deploy fund help install snapshot format anvil zktest

DEFAULT_ANVIL_KEY := 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
DEFAULT_ZKSYNC_LOCAL_KEY := 0x7726827caac94a7f9e1b160f7ea819f172f7b6f9d2a97f992c38edeab82d4110

all: clean remove install update build

# Clean the repo
clean  :; forge clean

# Remove modules
remove :; rm -rf .gitmodules && rm -rf .git/modules/* && rm -rf lib && touch .gitmodules && git add . && git commit -m "modules"

install :; forge install cyfrin/foundry-devops@0.2.2 && forge install foundry-rs/forge-std@v1.8.2 && forge install openzeppelin/openzeppelin-contracts@v5.0.2

# Update Dependencies
update:; forge update

build:; forge build

test :; forge test 

zktest :; foundryup-zksync && forge test --zksync && foundryup

snapshot :; forge snapshot

format :; forge fmt

anvil :; anvil -m 'test test test test test test test test test test test junk' --steps-tracing --block-time 1

LOCAL_NETWORK_ARGS := --rpc-url http://localhost:8545 --account anvilaccount --broadcast

SEPOLIA_NETWORK_ARGS := --rpc-url $(SEPOLIA_RPC_URL)  --account myaccount --broadcast

deploy-BasicNFT-local: 
	@forge script script/DeployBasicNFT.s.sol:DeployBasicNFT $(LOCAL_NETWORK_ARGS) -vvvv

deploy-BasicNFT-sepolia: 
	@forge script script/DeployBasicNFT.s.sol:DeployBasicNFT --rpc-url $(SEPOLIA_RPC_URL) --account myaccount --broadcast --verify --etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv

deploy-BasicNFT-base: 
	@forge script script/DeployBasicNFT.s.sol:DeployBasicNFT --rpc-url $(BASE_RPC_URL) --account myaccount --broadcast --verify --etherscan-api-key $(BASESCAN_API_KEY) -vvvv

deploy-MoodNFT-local: 
	@forge script script/DeployMoodNFT.s.sol:DeployMoodNFT $(LOCAL_NETWORK_ARGS) -vvvv

deploy-MoodNFT-sepolia: 
	@forge script script/DeployMoodNFT.s.sol:DeployMoodNFT --rpc-url $(SEPOLIA_RPC_URL) --account myaccount --broadcast --verify --etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv

deploy-MoodNFT-base: 
	@forge script script/DeployMoodNFT.s.sol:DeployMoodNFT --rpc-url $(BASE_RPC_URL) --account myaccount --broadcast --verify --etherscan-api-key $(BASESCAN_API_KEY) -vvvv

mint--MoodNFT-local:
	@forge script script/Interactions.s.sol:MintMoodNFT $(LOCAL_NETWORK_ARGS)

mint-BasicNFT-sepolia:
	@forge script script/Interactions.s.sol:MintBasicNFT $(SEPOLIA_NETWORK_ARGS)
