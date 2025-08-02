// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {MyToken} from "../src/MyToken.sol";

contract MyTokenTest is Test {
    MyToken public token;
    address public owner;
    address public user1;
    address public user2;

    function setUp() public {
        owner = address(this);
        user1 = makeAddr("user1");
        user2 = makeAddr("user2");
        token = new MyToken();
    }

    function test_Constructor() public view {
        assertEq(token.totalSupply(), 0);
    }

    function test_Mint() public {
        uint256 mintAmount = 1000;
        token.mint(user1, mintAmount);
        
        assertEq(token.balanceOf(user1), mintAmount);
        assertEq(token.totalSupply(), mintAmount);
    }

    function test_MintOnlyOwner() public {
        vm.prank(user1);
        vm.expectRevert("Only the owner can perform this action");
        token.mint(user2, 100);
    }

    function test_Transfer() public {
        uint256 initialAmount = 1000;
        uint256 transferAmount = 500;
        
        token.mint(user1, initialAmount);
        vm.prank(user1);
        bool success = token.transfer(user2, transferAmount);
        
        assertTrue(success);
        assertEq(token.balanceOf(user1), initialAmount - transferAmount);
        assertEq(token.balanceOf(user2), transferAmount);
    }

    function test_TransferInsufficientBalance() public {
        uint256 initialAmount = 100;
        uint256 transferAmount = 200;
        
        token.mint(user1, initialAmount);
        vm.prank(user1);
        vm.expectRevert("Not enough balance.");
        token.transfer(user2, transferAmount);
    }

    function test_BalanceOf() public {
        uint256 amount = 500;
        token.mint(user1, amount);
        assertEq(token.balanceOf(user1), amount);
        assertEq(token.balanceOf(user2), 0);
    }

    function testFuzz_Mint(uint256 amount) public {
        vm.assume(amount > 0 && amount < type(uint256).max / 2);
        token.mint(user1, amount);
        assertEq(token.balanceOf(user1), amount);
        assertEq(token.totalSupply(), amount);
    }

    function testFuzz_Transfer(uint256 mintAmount, uint256 transferAmount) public {
        vm.assume(mintAmount > 0 && mintAmount < type(uint256).max / 2);
        vm.assume(transferAmount > 0 && transferAmount <= mintAmount);
        
        token.mint(user1, mintAmount);
        vm.prank(user1);
        bool success = token.transfer(user2, transferAmount);
        
        assertTrue(success);
        assertEq(token.balanceOf(user1), mintAmount - transferAmount);
        assertEq(token.balanceOf(user2), transferAmount);
    }
}
