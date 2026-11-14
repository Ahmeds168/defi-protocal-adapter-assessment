# Candidate Task: ERC-4626 Protocol Adapter

## Context
You are implementing a small Solidity adapter for one configured ERC-4626 vault. This is a standalone assessment using local mock contracts. It does not connect to a production platform, MPC system, wallet service, or live DeFi protocol.

## Objective
Complete `deposit()` and `withdraw()` in `src/adapters/ERC4626Adapter.sol`.

### Deposit requirements
1. Reject a zero asset amount and zero receiver using the declared custom errors.
2. Pull the underlying asset from `msg.sender` into the adapter using `SafeERC20`.
3. Approve the configured vault to spend the required amount.
4. Call `vault.deposit(assets, receiver)` and return the shares minted.
5. Clear any remaining vault allowance after the call.
6. Emit `AdapterDeposit` with the caller, receiver, assets, and shares.

### Withdraw requirements
1. Reject a zero asset amount and zero receiver using the declared custom errors.
2. Call `vault.withdraw(assets, receiver, msg.sender)` and return the shares burned.
3. Emit `AdapterWithdraw` with the caller, receiver, assets, and shares.
4. Do not transfer the user's shares into the adapter. The vault uses its ERC-20 allowance mechanism for `owner = msg.sender`.

## Constraints
- Use Solidity 0.8.24 and the existing Foundry project.
- Keep the configured vault immutable; do not add arbitrary vault targets or admin controls.
- Use the provided SafeERC20 and ReentrancyGuard imports.
- Do not introduce external services, RPC calls, private keys, or live protocol dependencies.
- You may add tests and helper code, but explain any material design changes.

## Deliverables
- Completed adapter implementation.
- At least two additional meaningful tests beyond the supplied tests.
- A short explanation of failure handling, allowance management, and reentrancy considerations.

## Suggested timebox
For a live session, spend approximately 5 minutes reviewing the code, 15–20 minutes implementing one function or a focused extension, and 5–10 minutes testing and explaining trade-offs. The full task can be completed as a take-home exercise if agreed in advance.
