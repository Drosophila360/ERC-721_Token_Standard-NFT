// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {IERC721} from "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import {IERC721Metadata} from "@openzeppelin/contracts/token/ERC721/extensions/IERC721Metadata.sol";
import {IERC721Errors} from "@openzeppelin/contracts/interfaces/draft-IERC6093.sol";
import {BlockShell} from "../src/BlockShell.sol";
import {DeployBlockShell} from "../script/DeployBlockShell.s.sol";
import {MintBlockShell} from "../script/MintBlockShell.s.sol";

contract BlockShellTest is Test {
    BlockShell private blockshell;
    address private alice = makeAddr("alice");
    address private bob = makeAddr("bob");
    string private constant URI = "ipfs://metadata/one.json";

    function setUp() public {
        blockshell = new BlockShell();
    }

    // Contract metadata and ERC-721 interface
    function testCollectionHasExpectedNameSymbolAndInterfaces() public view {
        assertEq(blockshell.name(), "BlockShell");
        assertEq(blockshell.symbol(), "BSH");
        assertTrue(blockshell.supportsInterface(type(IERC721).interfaceId));
        assertTrue(blockshell.supportsInterface(type(IERC721Metadata).interfaceId));
    }

    // Minting and token metadata
    function testMintAssignsFirstTokenAndURIToCaller() public {
        vm.prank(alice);
        blockshell.mintNFT(URI);

        assertEq(blockshell.ownerOf(0), alice);
        assertEq(blockshell.balanceOf(alice), 1);
        assertEq(blockshell.tokenURI(0), URI);
    }

    function testMintsSequentialIdsAndKeepsEachURI() public {
        vm.startPrank(alice);
        blockshell.mintNFT(URI);
        blockshell.mintNFT("ipfs://metadata/two.json");
        vm.stopPrank();

        assertEq(blockshell.ownerOf(0), alice);
        assertEq(blockshell.ownerOf(1), alice);
        assertEq(blockshell.tokenURI(0), URI);
        assertEq(blockshell.tokenURI(1), "ipfs://metadata/two.json");
        assertEq(blockshell.balanceOf(alice), 2);
    }

    function testMintUsesCallingAccountAsOwner() public {
        vm.prank(alice);
        blockshell.mintNFT(URI);
        vm.prank(bob);
        blockshell.mintNFT(URI);

        assertEq(blockshell.ownerOf(0), alice);
        assertEq(blockshell.ownerOf(1), bob);
    }

    function testRevertWhenReadingOwnerOfUnmintedToken() public {
        vm.expectRevert(abi.encodeWithSelector(IERC721Errors.ERC721NonexistentToken.selector, 0));
        blockshell.ownerOf(0);
    }

    // Standard ERC-721 ownership and approvals remain available.
    function test_OwnerCanTransferMintedToken() public {
        vm.prank(alice);
        blockshell.mintNFT(URI);

        vm.prank(alice);
        blockshell.transferFrom(alice, bob, 0);

        assertEq(blockshell.ownerOf(0), bob);
        assertEq(blockshell.balanceOf(alice), 0);
        assertEq(blockshell.balanceOf(bob), 1);
    }

    function test_ApprovedAccountCanTransferMintedToken() public {
        vm.prank(alice);
        blockshell.mintNFT(URI);
        vm.prank(alice);
        blockshell.approve(bob, 0);

        vm.prank(bob);
        blockshell.transferFrom(alice, bob, 0);
        assertEq(blockshell.ownerOf(0), bob);
    }

    // Deployment script
    function testDeployScriptDeploysAndReturnsBlockShell() public {
        DeployBlockShell deployScript = new DeployBlockShell();
        BlockShell deployed = deployScript.run();

        assertGt(address(deployed).code.length, 0);
        assertEq(deployed.name(), "BlockShell");
        assertEq(deployed.symbol(), "BSH");
    }
}
