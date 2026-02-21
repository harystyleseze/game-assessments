// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {SchoolManagement} from "../src/SchoolManagement.sol";

contract SchoolManagementScript is Script {
    SchoolManagement public schoolManagement;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();


        address tokenAddress = 0x506dEaE3532D4e8f03e7307e9b941A1461AbaA7F;
        
        schoolManagement = new SchoolManagement(tokenAddress);

        // Set up initial level fees
        schoolManagement.setLevelFee(100, 1000 * 10**18);
        schoolManagement.setLevelFee(200, 2000 * 10**18);
        schoolManagement.setLevelFee(300, 3000 * 10**18);
        schoolManagement.setLevelFee(400, 4000 * 10**18);

        vm.stopBroadcast();
    }
}