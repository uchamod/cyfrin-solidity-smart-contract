// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract SimpleStorge{
   //these global varibles are stord in storage
   //parametes gonna be tempory one (memory,calldata) may need to specify by keyword
   //structs,arrays and maps needs to be specified in functions
    uint256 public value; 
    //struct-to create coustom data type
    struct Person{
        uint256 age;
        string name;
    }
    Person[] public people; //[] empty dymamic array - can also define static ones setting maximum indexes
    Person public jhon=Person(20,"jhon deo");
    //mapping 
    mapping(string => uint256) public personsMapping;
    function set_value(uint _value) public {
        value=_value;
    }
   
    function retrive() public view returns (uint) {
       return value;
    }
   //calldata-temporory varible cannot modify
   //memory-tempory but can modified
   //storage-perment and modifieble
    function addpeople(uint256 _age,string memory _name) public {
        people.push(Person(_age,_name));
        personsMapping[_name]=_age;
    }
    
}