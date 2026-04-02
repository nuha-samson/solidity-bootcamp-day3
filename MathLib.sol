// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Library with math functions
library MathLib {
    // Subtraction function
    function sub(uint256 a, uint256 b) public pure returns (uint256) {
        // Check to avoid underflow (can't go below 0)
        require(a >= b, "Cannot subtract larger number");
        return a - b;
    }
    
    // Multiplication function
    function multiply(uint256 a, uint256 b) public pure returns (uint256) {
        return a * b;
    }
}

// Contract that uses the library
contract Calculator {
    // Using the library for uint256 operations
    using MathLib for uint256;
    
    // Function to subtract using library
    function subtract(uint256 a, uint256 b) public pure returns (uint256) {
        return MathLib.sub(a, b);
    }
    
    // Function to multiply using library
    function multiply(uint256 a, uint256 b) public pure returns (uint256) {
        return MathLib.multiply(a, b);
    }
    
    // Alternative way - using the library directly on uint256
    function subtractWithUsing(uint256 a, uint256 b) public pure returns (uint256) {
        return a.sub(b);
    }
    
    function multiplyWithUsing(uint256 a, uint256 b) public pure returns (uint256) {
        return a.multiply(b);
    }
}