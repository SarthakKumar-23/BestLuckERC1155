// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {BestLuck} from "../src/BestLuck.sol";

contract DeployBestLuck is Script {
    function run() public {
        uint256 privateKey = vm.envUint("PRIVATE_KEY");
        address owner = vm.addr(privateKey);

        vm.startBroadcast(privateKey);
        BestLuck bestLuck = new BestLuck(owner);
        vm.stopBroadcast();
    }
}