// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract DatatypeExample{

    uint256 public age=25; //+ve values

    bool public isStud=true;

    address public owner;   //wallet address

    string public name="divya";

    bytes32 public hashValue;

    constructor(){
        owner=msg.sender;            //who deployed contract
        hashValue=keccak256(abi.encodePacked("hello"));
    }

 

}