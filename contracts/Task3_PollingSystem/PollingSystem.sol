// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract PollingSystem {
    struct Poll {
        string title;
        string[] options;
        uint256 endTime;
        mapping(uint256 => uint256) voteCounts;
        bool exists;
    }

    mapping(uint256 => Poll) public polls;
    mapping(uint256 => mapping(address => bool)) public hasVoted;
    uint256 public pollCount;

    function createPoll(string memory _title, string[] memory _options, uint256 _duration) public {
        require(_options.length > 1, "At least two options required");
        
        pollCount++;
        Poll storage newPoll = polls[pollCount];
        newPoll.title = _title;
        newPoll.options = _options;
        newPoll.endTime = block.timestamp + _duration;
        newPoll.exists = true;
    }

    function vote(uint256 _pollId, uint256 _optionIndex) public {
        require(polls[_pollId].exists, "Poll does not exist");
        require(block.timestamp < polls[_pollId].endTime, "Poll has ended");
        require(!hasVoted[_pollId][msg.sender], "Already voted");
        require(_optionIndex < polls[_pollId].options.length, "Invalid option");

        polls[_pollId].voteCounts[_optionIndex]++;
        hasVoted[_pollId][msg.sender] = true;
    }

    function getWinner(uint256 _pollId) public view returns (string memory winnerName, uint256 winnerVoteCount) {
        require(polls[_pollId].exists, "Poll does not exist");
        require(block.timestamp >= polls[_pollId].endTime, "Poll has not ended");

        uint256 winningVoteCount = 0;
        uint256 winningOptionIndex = 0;
        bool tie = false;

        for (uint256 i = 0; i < polls[_pollId].options.length; i++) {
            if (polls[_pollId].voteCounts[i] > winningVoteCount) {
                winningVoteCount = polls[_pollId].voteCounts[i];
                winningOptionIndex = i;
                tie = false;
            } else if (polls[_pollId].voteCounts[i] == winningVoteCount && winningVoteCount > 0) {
                tie = true;
            }
        }

        if (tie) {
            return ("Tie", winningVoteCount);
        }

        return (polls[_pollId].options[winningOptionIndex], winningVoteCount);
    }
    
    function getPollOptions(uint256 _pollId) public view returns (string[] memory) {
        return polls[_pollId].options;
    }
}
