// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

//targets
//user can fund money
//owner of the contract can widraw
//set up the minimum amount can be funded
contract FundMe{
    
    uint256 public value=10;

    //fund for the contract
    function fund()public payable {

        //require mean the condition should be satisfy otherwise it's revert the function operations
        //revert means it's reset previous operation done in the function
         value +=10;
        require(msg.value > 1e18,"did't send enough ETH");// 1e18 = 1ETH = 10*18 wei
    }
    //only owner can widraw the funds
    function withdraw()public payable {}
}