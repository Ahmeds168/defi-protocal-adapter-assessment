// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Test} from "forge-std/Test.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {MockERC20} from "./mocks/MockERC20.sol";
import {MockERC4626Vault} from "./mocks/MockERC4626Vault.sol";
import {ERC4626Adapter} from "../src/adapters/ERC4626Adapter.sol";
import {IERC4626} from "../src/interfaces/IERC4626.sol";

contract ERC4626AdapterTest is Test {
    uint256 internal constant STARTING_ASSETS = 1_000 ether;
    uint256 internal constant DEPOSIT_ASSETS = 100 ether;

    MockERC20 internal asset;
    MockERC4626Vault internal vault;
    ERC4626Adapter internal adapter;
    address internal alice = makeAddr("alice");
    address internal bob = makeAddr("bob");

    function setUp() public {
        asset = new MockERC20();
        vault = new MockERC4626Vault(IERC20(address(asset)));
        adapter = new ERC4626Adapter(
    IERC4626(address(vault))
);
        asset.mint(alice, STARTING_ASSETS);
        vm.prank(alice);
        asset.approve(address(adapter), type(uint256).max);
    }

    function testDepositMintsSharesToReceiver() public {
        vm.prank(alice);
        uint256 shares = adapter.deposit(DEPOSIT_ASSETS, bob);

        assertEq(shares, DEPOSIT_ASSETS);
        assertEq(vault.balanceOf(bob), DEPOSIT_ASSETS);
        assertEq(asset.balanceOf(alice), STARTING_ASSETS - DEPOSIT_ASSETS);
        assertEq(asset.balanceOf(address(vault)), DEPOSIT_ASSETS);
        assertEq(asset.allowance(address(adapter), address(vault)), 0);
    }

    function testWithdrawBurnsCallersSharesAndPaysReceiver() public {
        vm.startPrank(alice);
        adapter.deposit(DEPOSIT_ASSETS, alice);
        vault.approve(address(adapter), DEPOSIT_ASSETS);
        uint256 sharesBurned = adapter.withdraw(40 ether, bob);
        vm.stopPrank();

        assertEq(sharesBurned, 40 ether);
        assertEq(vault.balanceOf(alice), 60 ether);
        assertEq(asset.balanceOf(bob), 40 ether);
    }

    function testDepositRejectsZeroAmount() public {
        vm.prank(alice);
        vm.expectRevert(ERC4626Adapter.ZeroAmount.selector);
        adapter.deposit(0, bob);
    }

    function testDepositRejectsZeroReceiver() public {
        vm.prank(alice);
        vm.expectRevert(ERC4626Adapter.ZeroAddress.selector);
        adapter.deposit(DEPOSIT_ASSETS, address(0));
    }

    function testWithdrawRequiresShareAllowance() public {
        vm.prank(alice);
        adapter.deposit(DEPOSIT_ASSETS, alice);

        vm.prank(alice);
        vm.expectRevert();
        adapter.withdraw(10 ether, bob);
    }

    function testWithdrawRejectsZeroAmount() public {
        vm.prank(alice);
        vm.expectRevert(ERC4626Adapter.ZeroAmount.selector);
        adapter.withdraw(0, bob);
    }

    function testWithdrawRejectsZeroReceiver() public {
        vm.prank(alice);
        vm.expectRevert(ERC4626Adapter.ZeroAddress.selector);
        adapter.withdraw(1 ether, address(0));
    }
}
