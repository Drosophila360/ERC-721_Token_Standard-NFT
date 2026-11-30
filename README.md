# BlockShell NFT

BlockShell is a small ERC-721 project built with Foundry. It deploys an NFT collection named **BlockShell** (`BSH`), lets callers mint tokens with their own metadata URI, and includes scripts for deploying the collection and minting a sample pug NFT.

## How it works

- `src/BlockShell.sol` extends OpenZeppelin's ERC-721 implementation. Token IDs start at `0` and increase with each mint. Each token stores the URI supplied to `mintNFT`; the caller receives the token.
- `script/DeployBlockShell.s.sol` deploys the collection.
- `script/MintBlockShell.s.sol` finds the latest recorded BlockShell deployment on the current chain and mints a token using the URI in `script/Constants.s.sol`.
- `test/BlockShell.t.sol` covers collection metadata, minting, ownership, token URIs, transfers, approvals, and deployment.

The sample URI points to IPFS metadata. To mint a different NFT, update `PUG` in `script/Constants.s.sol` to the URI of your metadata JSON.

## Requirements

- [Foundry](https://book.getfoundry.sh/) (`forge`, `cast`, and `anvil`)
- Git submodules for the Solidity dependencies

Initialize the Git submodules and run the test suite:

```sh
git submodule update --init --recursive
forge test
```

## Local deployment

Start a local Anvil node in one terminal:

```sh
anvil
```

Then, in another terminal, set `ANVIL_PRIVATE_KEY` to a private key printed by Anvil and deploy and mint:

```sh
forge script script/DeployBlockShell.s.sol:DeployBlockShell \
  --rpc-url http://127.0.0.1:8545 \
  --private-key "$ANVIL_PRIVATE_KEY" \
  --broadcast

forge script script/MintBlockShell.s.sol:MintBlockShell \
  --rpc-url http://127.0.0.1:8545 \
  --private-key "$ANVIL_PRIVATE_KEY" \
  --broadcast
```

Anvil's development keys are public and for local testing only. Never fund or reuse them on a public network.

## Sepolia deployment

Configure a Foundry account named `devAccount` (or pass another account with `ACCOUNT=...`) and set `SEPOLIA_RPC_URL` and `ETHERSCAN_API_KEY` in `.env`. Then run:

```sh
make deploy-blockshell-sepolia
make mint-blockshell-sepolia
```

The deploy target broadcasts and verifies the contract. The mint target uses the most recent BlockShell deployment recorded by Foundry DevOps for the selected chain.

## Dependencies

- [OpenZeppelin Contracts](https://github.com/OpenZeppelin/openzeppelin-contracts)
- [Foundry DevOps](https://github.com/Cyfrin/foundry-devops)
- [Forge Standard Library](https://github.com/foundry-rs/forge-std)
