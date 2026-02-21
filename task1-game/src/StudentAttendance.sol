// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract StudentAttendance {
    struct Student {
        string name;
        uint age;
        bool present;
    }

    Student[] public students;

    event StudentAdded(uint indexed studentId, string name, uint age);
    event AttendanceUpdated(uint indexed studentId, bool present);

    function addStudent(string memory _name, uint _age) public {
        students.push(Student(_name, _age, false));
        emit StudentAdded(students.length - 1, _name, _age);
    }

    function updateAttendance(uint _studentId, bool _present) public {
        require(_studentId < students.length, "Student does not exist");
        students[_studentId].present = _present;
        emit AttendanceUpdated(_studentId, _present);
    }

    function getStudentsCount() public view returns (uint) {
        return students.length;
    }

    function getStudent(uint _studentId) public view returns (string memory, uint, bool) {
        require(_studentId < students.length, "Student does not exist");
        Student memory s = students[_studentId];
        return (s.name, s.age, s.present);
    }
}