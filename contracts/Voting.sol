// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// contract Voting {
//     address public admin;

//     struct Candidate {
//         string name;
//         uint voteCount;
//     }

//     Candidate[] public candidates;

//     mapping(address => bool) public hasVoted;

//     constructor(string[] memory _candidateNames) {
//         admin = msg.sender;

//         for (uint i = 0; i < _candidateNames.length; i++) {
//             candidates.push(
//                 Candidate({name: _candidateNames[i], voteCount: 0})
//             );
//         }
//     }

//     function vote(uint _candidateIndex) public {
//         require(!hasVoted[msg.sender], "You have already voted");
//         require(_candidateIndex < candidates.length, "Invalid candidate");

//         hasVoted[msg.sender] = true;
//         candidates[_candidateIndex].voteCount++;
//     }

//     function getCandidatesCount() public view returns (uint) {
//         return candidates.length;
//     }
// }

contract Voting {
    struct Candidate {
        string name;
        uint voteCount;
    }

    address public admin;
    uint public endTime;

    Candidate[] public candidates;
    mapping(address => bool) public hasVoted;

    // 🔔 Event
    event VoteCast(address voter, uint candidateIndex);

    // 🔐 Admin modifier
    modifier onlyAdmin() {
        require(msg.sender == admin, "Only admin allowed");
        _;
    }

    // ⏰ Constructor
    constructor(string[] memory _candidateNames, uint _durationMinutes) {
        admin = msg.sender;
        endTime = block.timestamp + (_durationMinutes * 1 minutes);

        for (uint i = 0; i < _candidateNames.length; i++) {
            candidates.push(Candidate(_candidateNames[i], 0));
        }
    }

    // 🗳 Vote
    function vote(uint _candidateIndex) public {
        require(block.timestamp < endTime, "Election ended");
        require(!hasVoted[msg.sender], "Already voted");
        require(_candidateIndex < candidates.length, "Invalid candidate");

        hasVoted[msg.sender] = true;
        candidates[_candidateIndex].voteCount++;

        emit VoteCast(msg.sender, _candidateIndex);
    }

    // 👤 Admin can add candidates
    function addCandidate(string memory _name) public onlyAdmin {
        candidates.push(Candidate(_name, 0));
    }

    // 📊 Get candidate (frontend)
    function getCandidate(
        uint index
    ) public view returns (string memory, uint) {
        Candidate memory c = candidates[index];
        return (c.name, c.voteCount);
    }

    // 🧮 Total candidates
    function getCandidatesCount() public view returns (uint) {
        return candidates.length;
    }
}
