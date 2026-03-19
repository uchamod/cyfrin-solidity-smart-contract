// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {SimpleDataStorage} from "simpleStorage.sol";

contract MySimpleData is SimpleDataStorage{
   //override function
     function set_value(uint _value) public override {
        value=_value;
    }
}