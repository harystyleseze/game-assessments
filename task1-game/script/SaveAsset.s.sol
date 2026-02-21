// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {SaveAsset} from "../src/SaveAsset.sol";

contract SaveAssetScript is Script {
    SaveAsset public saveAsset;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        address tokenAddress = 0x915a53afe2c2BdDC9C6ffd690ae77C21e1C8a99a;
        
        saveAsset = new SaveAsset(tokenAddress);

        vm.stopBroadcast();
    }
}