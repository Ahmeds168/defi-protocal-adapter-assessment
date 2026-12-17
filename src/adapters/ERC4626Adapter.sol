// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import {IERC4626} from "../interfaces/IERC4626.sol";

/// @notice Assessment adapter for one configured ERC-4626 vault.
/// @dev This is an isolated exercise contract, not production custody infrastructure.
contract ERC4626Adapter is ReentrancyGuard {
    using SafeERC20 for IERC20;

    IERC4626 public immutable vault;
    IERC20 public immutable asset;

    error ZeroAmount();
    error ZeroAddress();

    event AdapterDeposit(address indexed caller, address indexed receiver, uint256 assets, uint256 shares);
    event AdapterWithdraw(address indexed caller, address indexed receiver, uint256 assets, uint256 shares);

    constructor(IERC4626 vault_) {
        if (address(vault_) == address(0)) revert ZeroAddress();
        vault = vault_;
        address assetAddress = vault_.asset();
        if (assetAddress == address(0)) revert ZeroAddress();
        asset = IERC20(assetAddress);
    }

    /// @notice Deposit caller-owned underlying assets into the configured vault.
    /// @dev Candidate implementation task. Caller must approve this adapter first.
    function deposit(uint256 assets, address receiver) external nonReentrant returns (uint256 shares) {
        // TODO(candidate): validate assets and receiver.
        // TODO(candidate): pull assets from msg.sender using SafeERC20.
        // TODO(candidate): approve the configured vault for exactly `assets`.
        // TODO(candidate): call vault.deposit(assets, receiver).
        // TODO(candidate): clear any residual vault allowance.
        // TODO(candidate): emit AdapterDeposit and return shares.
        


 require(assets != 0, "Assets cannot be zero");

    require(receiver != address(0), "Invalid receiver");

    asset.safeTransferFrom(
        msg.sender,
        address(this),
        assets
    );

    asset.forceApprove(address(vault), assets);

    shares = vault.deposit(assets, receiver);

    emit AdapterDeposit(
        msg.sender,
        receiver,
        assets,
        shares
    );

    return shares;





        assets; receiver;
        revert("TODO: implement deposit");
    }

    /// @notice Withdraw underlying assets against caller-owned vault shares.
    /// @dev Caller must approve this adapter to spend their vault shares.
    function withdraw(uint256 assets, address receiver) external nonReentrant returns (uint256 shares) {
        // TODO(candidate): validate assets and receiver.
        // TODO(candidate): call vault.withdraw(assets, receiver, msg.sender).
        // TODO(candidate): emit AdapterWithdraw and return shares.
        assets; receiver;
        revert("TODO: implement withdraw");
    }
}
