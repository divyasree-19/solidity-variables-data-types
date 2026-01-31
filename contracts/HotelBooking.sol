// What is this project?
// This smart contract represents:
// One hotel room that can be booked ONCE by paying ETH.

// If room is Vacant → someone can book it.
// If room is Occupied → nobody else can.
// Payment goes to the owner.
// Booking emits an event.

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract HotelRoom{
    enum Status{Vacant,Occupied}
    // Vacant = 0
    // Occupied = 1
    Status public currentStatus;

    event Occupy(address _occupant, uint256 _value);
    // frontend apps can listen when booking happens.

    address payable public owner;

    constructor(){
        owner=payable(msg.sender);
        currentStatus=Status.Vacant;
    }

    modifier onlyWhileVacant(){
        require(currentStatus==Status.Vacant,"currently occupied.!!");
        _;
    }

    modifier costs(uint256 _amount){
        require(msg.value >= _amount,"Not enough Ether provided..") ;
        _;
    }


// Anyone can call it (public)

// Must send ETH (payable)

// Room must be Vacant

// Must send at least 2 ETH
     function book()
        public
        payable
        onlyWhileVacant
        costs(2 ether)
    {
        currentStatus = Status.Occupied;

        (bool sent, ) = owner.call{value: msg.value}("");
        require(sent);

        emit Occupy(msg.sender, msg.value);
    }

}