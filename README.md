# DeFi Protocol Adapter Assessment

A small, local-only Foundry assessment for Solidity developers. The candidate implements a fixed-target ERC-4626 adapter against a mock vault.

## Scope
- Solidity 0.8.24 / Foundry
- One configured ERC-4626 vault
- ERC-20 asset transfer and allowance handling
- ERC-4626 deposit and withdraw calls
- Unit tests against local mocks

This project does not implement or simulate MPC cryptography, TEE infrastructure, policy approvals, wallet creation, off-chain transaction orchestration, or production custody. Solidity interface calls perform ABI encoding as part of the EVM call; this is not an off-chain calldata-builder or event-indexer assessment.

## Dependencies
The project uses OpenZeppelin Contracts v5.0.2 and forge-std. Install pinned dependencies:

```bash
forge install foundry-rs/forge-std --no-commit
forge install OpenZeppelin/openzeppelin-contracts@v5.0.2 --no-commit
```

## Build and test

```bash
forge build
forge test -vv
```

The starter's adapter functions intentionally contain TODOs, so tests exercising deposit and withdrawal are expected to fail until the candidate implements them. Tests for validation are also expected to fail until the corresponding checks are implemented.

## Repository layout

```text
src/
  adapters/ERC4626Adapter.sol
  interfaces/IERC4626.sol
test/
  mocks/MockERC20.sol
  mocks/MockERC4626Vault.sol
  ERC4626Adapter.t.sol
script/DeployAssessment.s.sol
CANDIDATE_TASK.md
README.md
foundry.toml
```

## Important
This is an educational assessment scaffold, not audited production code. Do not deploy it with real assets or use it as custody infrastructure.
