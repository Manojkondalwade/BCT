// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentData {
    struct Student {
        uint256 rollNo;
        string name;
        uint8 age;
        string course;
    }

    Student[] private students;
    address public owner;

    event StudentAdded(uint256 rollNo, string name);
    event FallbackCalled(address sender, uint256 value, bytes data);

    constructor() {
        owner = msg.sender;
    }

    function addStudent(
        uint256 _rollNo,
        string memory _name,
        uint8 _age,
        string memory _course
    ) public {
        students.push(Student(_rollNo, _name, _age, _course));
        emit StudentAdded(_rollNo, _name);
    }

    function getStudent(uint256 index)
        public
        view
        returns (uint256, string memory, uint8, string memory)
    {
        require(index < students.length, "Invalid index");
        Student memory s = students[index];
        return (s.rollNo, s.name, s.age, s.course);
    }

    function getTotalStudents() public view returns (uint256) {
        return students.length;
    }

    // Called when ETH is sent with empty calldata
    receive() external payable {
        emit FallbackCalled(msg.sender, msg.value, "");
    }

    // Called when a non-existent function is called
    fallback() external payable {
        emit FallbackCalled(msg.sender, msg.value, msg.data);
    }
}