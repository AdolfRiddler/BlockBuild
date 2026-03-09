// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

struct emp_details{
    string Name;
    string designation;
    uint Salary;
}
contract emp{
    mapping(uint =>emp_details)public IdToDetails;

    function setDetails(
        uint _id,
        string memory _name,
        string memory _desg,
        uint _sal
    )public{
        IdToDetails[_id]=emp_details({
            Name:_name,
            designation:_desg,
            Salary:_sal
        });
    }
    bool public ug = true;
    address public addr = msg.sender;
}
