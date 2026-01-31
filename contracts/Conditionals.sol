// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;
contract Loop{

uint[] public numbers;

uint public score;

function getNumber(uint _num) public{
    numbers.push(_num);
}

function addScore () public{
   
        uint highest = 0;

        for (uint i = 0; i < numbers.length; i++) {
            if (numbers[i] > 50 && numbers[i] > highest) {
                highest = numbers[i];
            }
        }

        score = highest;
}

function getTopScore() public view returns(uint){
 return score;
        
}
 
}