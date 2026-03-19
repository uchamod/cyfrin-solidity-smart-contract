// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract SimpleDataStorage{
      uint256 public value; 
   
    struct Person{
        uint256 age;
        string name;
    }
    Person[] public people; 
    Person public jhon=Person(20,"jhon deo");
    //mapping 
    mapping(string => uint256) public personsMapping;
    //virtual tell complier this is overriddeble
    function set_value(uint _value) public virtual {
        value=_value;
    }
   
    function retrive() public view returns (uint) {
       return value;
    }
  
    function addpeople(uint256 _age,string memory _name) public {
        people.push(Person(_age,_name));
        personsMapping[_name]=_age;
    }
}