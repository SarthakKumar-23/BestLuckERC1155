// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {BestLuck} from "../src/BestLuck.sol";

contract BestLuckTest is Test {
    BestLuck private bestLuck;
    address private owner = address(0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266);
    address private user1 = address(0x70997970C51812dc3A010C7d01b50e0d17dc79C8);
    address private user2 = address(0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC);

    function setUp() public {
        bestLuck = new BestLuck(owner);
    }

    function testMint() public {
        vm.prank(owner);
        bestLuck.mint(user1, 1, 100, "");
        assertEq(bestLuck.balanceOf(user1, 1), 100);
    }

    function testPause() public {
        vm.prank(owner);
        bestLuck.pause();
        vm.prank(owner);
        vm.expectRevert();
        bestLuck.mint(user1, 1, 100, "");
    }

    function testUnpause() public {
        vm.prank(owner);
        bestLuck.pause();
        vm.prank(owner);
        bestLuck.unpause();
        vm.prank(owner);
        bestLuck.mint(user1, 1, 100, "");
        assertEq(bestLuck.balanceOf(user1, 1), 100);
    }

    function testMintBatch() public {
        vm.prank(owner);
        uint256[] memory ids = new uint256[](2);
        uint256[] memory amounts = new uint256[](2);
        ids[0] = 1;
        ids[1] = 2;
        amounts[0] = 100;
        amounts[1] = 200;
        bestLuck.mintBatch(user1, ids, amounts, "");
        assertEq(bestLuck.balanceOf(user1, 1), 100);
        assertEq(bestLuck.balanceOf(user1, 2), 200);
    }
}