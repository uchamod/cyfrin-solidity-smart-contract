// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {SimpleDataStorage} from "simpleStorage.sol";

contract StorageFactory {
    
    //list of contract
    SimpleDataStorage[] public listOfSimpleDataStorage;
   //crate new contract aka deploye new contract
    function createSimpleDataStorage()public {
        SimpleDataStorage dataStorage=new SimpleDataStorage();

        listOfSimpleDataStorage.push(dataStorage);
    }
    
    //get contract from list
    function getContractByIndex(uint256 _storageindex)public view returns (uint256){
        return listOfSimpleDataStorage[_storageindex].retrive();
    }
    //get contract from list
    function storeData(uint256 _storageindex,uint _value)public{
        listOfSimpleDataStorage[_storageindex].set_value(_value);
    }



}