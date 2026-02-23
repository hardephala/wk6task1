// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {PropertyPro} from "../src/Property.sol";

contract ProperyScript is Script {
    PropertyPro public property;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        property = new PropertyPro(msg.sender);

        vm.stopBroadcast();
    }
}
