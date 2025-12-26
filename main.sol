// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

contract TodoList {
    struct Task {
        string name;
        bool status;
        // status true if task done else false
    };
    Task[] listOfTasks;


    function setTask(string memory _name) public {
        Task newTask = Task(_name, false);
        listOfTasks.push(newTask);
    }

    function setTaskStatus(uint _index, bool _status) public  {
        require(_index < listOfTasks.length, "Task not found");
        listOfTasks[_index].status = _status;
    }

    function getTasks() public view returns (Task[] memory){
        return listOfTasks;
    }
}
