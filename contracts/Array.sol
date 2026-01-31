// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract arrayEg{
    uint[] public numbers;

    //add value
    function addNumber(uint _num) public {
        numbers.push(_num);
    }

    //get value
    function getLength() public view returns(uint){
        return numbers.length;
    }

    //get whole array
    function getAll() public view returns(uint[] memory){
        return numbers;
    }



}