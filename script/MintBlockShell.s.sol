// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {DevOpsTools} from "foundry-devops/DevOpsTools.sol";
import {BlockShell} from "../src/BlockShell.sol";
import {Constants} from "./Constants.s.sol";

contract MintBlockShell is Script, Constants {
    function run() external {
        vm.startBroadcast();
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment("BlockShell", block.chainid);
        mintBlockShellNFT(mostRecentlyDeployed);
        vm.stopBroadcast();
    }

    function mintBlockShellNFT(address blockShellAddress) public {
        BlockShell(blockShellAddress).mintNFT(Constants.PUG);
    }
}
