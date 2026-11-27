// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {BlockShell} from "../src/BlockShell.sol";

contract DeployBlockShell is Script {
    function run() external returns (BlockShell) {
        vm.startBroadcast();
        BlockShell blockShell = new BlockShell();
        vm.stopBroadcast();
        return blockShell;
    }
}
