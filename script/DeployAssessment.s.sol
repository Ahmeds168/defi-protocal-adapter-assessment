// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {MockERC20} from "../test/mocks/MockERC20.sol";
import {MockERC4626Vault} from "../test/mocks/MockERC4626Vault.sol";
import {ERC4626Adapter} from "../src/adapters/ERC4626Adapter.sol";
import {IERC4626} from "../src/interfaces/IERC4626.sol";

/// @notice Optional local deployment script; no private keys or live network required.
contract DeployAssessment is Script {
    function run() external returns (MockERC20 asset, MockERC4626Vault vault, ERC4626Adapter adapter) {
        vm.startBroadcast();
        asset = new MockERC20();
        vault = new MockERC4626Vault(IERC20(address(asset)));
       adapter = new ERC4626Adapter(
    IERC4626(address(vault))
);
        vm.stopBroadcast();
    }
}
