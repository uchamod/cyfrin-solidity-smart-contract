// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract SimpleStorge{

    uint public value; //defult visibility type is "internal" which is only internaly acssible 
     //other visibilities
     //external,internal,private
     //also public is equal to get function
    function set_value(uint _value) public {
        value=_value;
    }
    //with view
    function retrive() public view returns (uint) {
       return value;
    }
    //with pure
     function add(uint a, uint b) public pure returns(uint) {
        return a + b;
    }
    //view → reads blockchain data.cannot modify
   //pure → uses no blockchain data.cannot accsess blockchain data.only work with parametes
}