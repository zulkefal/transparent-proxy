
**Project**
- **Name**: Transparent Proxy example (Foundry)
- **Purpose**: Example repository demonstrating an upgradeable proxy pattern using OpenZeppelin-compatible upgradeable contracts and Foundry scripts/tests.

**Overview**
- **What it shows**: Deploying a proxied implementation, upgrading the implementation, and running tests that exercise upgrade and ownership edge-cases.
- **Tech stack**: `solidity` (contracts in `src/`), `forge` (Foundry) for scripts and tests, OpenZeppelin upgradeable libraries in `lib/`.

**Repository Structure**
- **`src/`**: Core contracts (`Transparent.sol`, `BoxV2.sol`, etc.).
- **`script/`**: Deployment and upgrade scripts (`Transparent.s.sol`, `NewImp.s.sol`, `Upgrade.s.sol`).
- **`test/`**: Foundry tests (`Transparent.t.sol`).
- **`lib/`**: External deps (OpenZeppelin, `forge-std`).

**Quick Usage**
- **Deploy Transparent (proxy + implementation)**: `forge script script/Transparent.s.sol:DeployTransparent --rpc-url $SEPOLIA_RPC_URL --broadcast --verify -vvvvvv`
- **Deploy new implementation**: `forge script script/NewImp.s.sol:DeployNewImp --rpc-url $SEPOLIA_RPC_URL --broadcast --verify -vvvvvv`
- **Run upgrade script (proxyAdmin + upgrade)**: `forge script script/Upgrade.s.sol:DeployUpgrade --rpc-url $SEPOLIA_RPC_URL --broadcast --verify -vvvvvv`

**Testing**
- **Run all tests**: `forge test -vvvvvv`
- **Run a specific test**: `forge test --match-test testMainUpgrade --fork-url $SEPOLIA_RPC_URL -vvvvvv`
- **Helpful flags**: `-vvvvvv` for verbose output and `--fork-url` to run tests against a forked chain.

**Verification & Etherscan**
- **Verify on Etherscan**: Scripts include `--verify` flags where applicable — ensure `ETHERSCAN_API_KEY` (or the appropriate API key for your chain) is set in the environment.

**Known Deployments (example outputs from previous runs)**
- **Box implementation deployed to**: `0xFBDdD5F3065e5c26cb0062Ee98F07A7fc006CD14`
- **Proxy deployed to**: `0xaa45a21a1807F08397E26CB34Ff3BFA24bedc94e`
- **ProxyAdmin deployed to**: `0xCccC120faA2b610a42fa166C1bc2f4A479330C0F`

**Notes & Tips**
- **Environment**: Set `SEPOLIA_RPC_URL` (or other RPC endpoint), `PRIVATE_KEY`, and `ETHERSCAN_API_KEY` in your shell prior to broadcasting transactions.
- **Remappings**: If you add libraries or change layout, update `remappings.txt` or `foundry.toml` as needed.
- **Upgrades safety**: When changing storage layout, follow OpenZeppelin's upgrade safety rules to avoid storage collisions.

**Troubleshooting**
- **Verification failures**: Ensure compiler versions and optimizer settings in `foundry.toml` match the compiled artifacts used for deployment.
- **Test flakiness**: Use `--fork-url` and a deterministic seed; increase verbosity with `-vvvvvv` to inspect failing traces.






forge script script/Transparent.s.sol:DeployTransparent --rpc-url $SEPOLIA_RPC_URL --broadcast --verify -vvvvvv

forge script script/NewImp.s.sol:DeployNewImp --rpc-url $SEPOLIA_RPC_URL --broadcast --verify -vvvvvv

forge script script/Upgrade.s.sol:DeployUpgrade --rpc-url $SEPOLIA_RPC_URL --broadcast --verify -vvvvvv

forge test --match-test testMainUpgrade --fork-url $SEPOLIA_RPC_URL -vvvvvv

forge test --match-test testDeployment -vvvvvv
forge test --match-test testReUpgrade -vvvvvv
forge test --match-test testValues -vvvvvv
forge test --match-test testNotOwnerUpgrade -vvvvvv
forge test --match-test testRenounceOwnershipUpgrade -vvvvvv





Box implementation deployed to: 0xFBDdD5F3065e5c26cb0062Ee98F07A7fc006CD14
Proxy deployed to: 0xaa45a21a1807F08397E26CB34Ff3BFA24bedc94e
ProxyAdmin deployed to: 0xCccC120faA2b610a42fa166C1bc2f4A479330C0F