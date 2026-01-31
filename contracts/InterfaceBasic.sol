// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

interface IHello {
    function sayHello() external view returns (string memory);
}

interface ICounter {
    function getCount() external view returns (uint);
    function increment() external;
}


contract Hello is IHello {

    function sayHello() external pure override returns (string memory) {
        return "Hi!";
    }
}



contract Counter is ICounter {

    uint private count;

    function getCount() external view override returns (uint) {
        return count;
    }

    function increment() external override {
        count++;
    }
}
