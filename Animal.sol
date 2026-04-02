// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Base contract (Parent)
contract Animal {
    // virtual means child contracts can override this
    function speak() public virtual pure returns (string memory) {
        return "Some animal sound";
    }
}

// Child contract - Dog
contract Dog is Animal {
    // override means we're replacing the parent function
    function speak() public override pure returns (string memory) {
        return "Bark";
    }
}

// Child contract - Cat
contract Cat is Animal {
    function speak() public override pure returns (string memory) {
        return "Meow";
    }
}