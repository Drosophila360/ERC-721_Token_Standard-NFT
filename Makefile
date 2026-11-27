-include .env

.PHONY: remove install deploy-blockshell mint-blockshell deploy-blockshell-sepolia mint-blockshell-sepolia

DEFAULT_ANVIL_KEY := 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
ACCOUNT ?= devAccount
SEPOLIA_SENDER ?= 0x802602c50f220BAc74354ee3Cf9A1e1C94c91803
ANVIL_RPC := http://127.0.0.1:8545

# Remove modules
remove :; rm -rf .gitmodules && rm -rf .git/modules/* && rm -rf lib && touch .gitmodules && git add . && git commit -m "modules"

# Install modules
install :; forge install openzeppelin/openzeppelin-contracts && forge install cyfrin/foundry-devops  && forge install foundry-rs/forge-std

# Local deployment-anvil
deploy-blockshell:
	@forge script script/DeployBlockShell.s.sol:DeployBlockShell \
		--rpc-url $(ANVIL_RPC) \
		--private-key $(DEFAULT_ANVIL_KEY) \
		--broadcast
		-vvvv

# Local minting-anvil
mint-blockshell:
	@forge script script/MintBlockShell.s.sol:MintBlockShell \
		--rpc-url $(ANVIL_RPC) \
		--private-key $(DEFAULT_ANVIL_KEY) \
		--broadcast
		-vvvv

# Testnet deployment-sepolia
deploy-blockshell-sepolia:
	@forge script script/DeployBlockShell.s.sol:DeployBlockShell \
		--rpc-url sepolia \
		--account $(ACCOUNT) \
		--sender $(SEPOLIA_SENDER) \
		--broadcast \
		--verify \
		--etherscan-api-key sepolia \
		-vvvv

# Testnet minting-sepolia
mint-blockshell-sepolia:
	@forge script script/MintBlockShell.s.sol:MintBlockShell \
		--rpc-url sepolia \
		--account $(ACCOUNT) \
		--sender $(SEPOLIA_SENDER) \
		--broadcast \
		-vvvv