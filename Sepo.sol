// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract Donation {
    address public owner;

    event Donated(address indexed donor, uint256 amount);
    event Withdrawn(address indexed recipient, uint256 amount);

    constructor() {
        owner = msg.sender;
    }

    function donate() public payable {
        emit Donated(msg.sender, msg.value);
    }

    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 contractBalance = address(this).balance;
        (bool success, ) = owner.call{value: contractBalance}("");
        require(success, "Transfer failed");
        emit Withdrawn(owner, contractBalance);
    }

    function viewMyBalance() public view returns(uint256) {
        return address(this).balance;
    }
}


