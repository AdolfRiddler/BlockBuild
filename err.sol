// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CustomErrorExample {

    error InsufficientBalance(uint256 available, uint256 required);
    error NotOwner(address sender, address owner);
    error ValueTooLarge(uint256 value, uint256 max);

    address public owner;
    uint256 public balance;
    uint256 public constant MAX_VALUE = 100;

    event BalanceUpdated(uint256 newBalance);
    event OwnershipTransferred(address newOwner);

    constructor() {
        owner = msg.sender;
    }

    function withdraw(uint256 amount) public {
        if (amount > balance) {
            revert InsufficientBalance(balance, amount);
        }

        balance -= amount;
        payable(msg.sender).transfer(amount);
        emit BalanceUpdated(balance);
    }

    function transferOwnership(address newOwner) public {
        if (msg.sender != owner) {
            revert NotOwner(msg.sender, owner);
        }

        owner = newOwner;
        emit OwnershipTransferred(newOwner);
    }

    function setValue(uint256 value) public {
        if (value > MAX_VALUE) {
            revert ValueTooLarge(value, MAX_VALUE);
        }
    }

    function deposit() public payable {
        balance += msg.value;
        emit BalanceUpdated(balance);
    }

    // Function to get the contract's balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}