// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {SchoolManagement} from "../src/SchoolManagement.sol";

contract SchoolManagementScript is Script {
    SchoolManagement public schoolManagement;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        address tokenAddress = 0x915a53afe2c2BdDC9C6ffd690ae77C21e1C8a99a;
        
        schoolManagement = new SchoolManagement(tokenAddress);

        vm.stopBroadcast();
    }
}