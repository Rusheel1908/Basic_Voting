// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {Voting} from "../src/Voting.sol";

contract DeployVoting is Script {
    function run () external{
    vm.startBroadcast();
    string [] memory names = new string [](2);
    names[0] = "Bob";
    names[1] = "Roy";
    new Voting(names);
    vm.stopBroadcast();
    }
}
