// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EmployeeManagement {
    struct Employee {
        uint emp_id;
        string name;
        string designation;
        uint salary;
    }

    mapping(uint => Employee) public employees;
    uint public employeeCount;

    function addEmployee(
        uint _emp_id,
        string memory _name,
        string memory _designation,
        uint _salary
    ) public {
        require(_emp_id > 0, "Employee ID must be greater than 0");
        require(bytes(_name).length > 0, "Name cannot be empty");
        require(bytes(_designation).length > 0, "Designation cannot be empty");
        require(_salary > 0, "Salary must be greater than 0");

        employees[_emp_id] = Employee(_emp_id, _name, _designation, _salary);
        employeeCount++;
    }

    function getEmployee(uint _emp_id) public view returns (Employee memory) {
        require(_emp_id > 0, "Employee ID must be greater than 0");
        require(employees[_emp_id].emp_id != 0, "Employee not found");

        return employees[_emp_id];
    }
}