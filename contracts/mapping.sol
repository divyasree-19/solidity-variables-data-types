// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Mapping{

    //mapping(KeyType => ValueType)
    mapping(address =>  uint) public balances;
    
    function setBalance(uint _amount) public{
     
        balances[msg.sender]+=_amount;
    }

    function getBalance(address _user) public view returns(uint){
            return balances[_user];
    }
}