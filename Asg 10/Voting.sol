// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {
    struct Candidate {
        uint256 id;
        string name;
        uint256 voteCount;
    }

    address public admin;
    bool public votingOpen;
    uint256 public candidatesCount;

    mapping(uint256 => Candidate) public candidates;
    mapping(address => bool) public hasVoted;

    event CandidateAdded(uint256 id, string name);
    event Voted(address indexed voter, uint256 indexed candidateId);
    event VotingStatusChanged(bool open);

    modifier onlyAdmin() {
        require(msg.sender == admin, "Only admin");
        _;
    }

    constructor() {
        admin = msg.sender;
    }

    function addCandidate(string memory _name) public onlyAdmin {
        require(!votingOpen, "Voting already started");
        candidatesCount++;
        candidates[candidatesCount] = Candidate(candidatesCount, _name, 0);
        emit CandidateAdded(candidatesCount, _name);
    }

    function startVoting() public onlyAdmin {
        require(candidatesCount >= 2, "Add at least 2 candidates");
        votingOpen = true;
        emit VotingStatusChanged(true);
    }

    function endVoting() public onlyAdmin {
        votingOpen = false;
        emit VotingStatusChanged(false);
    }

    function vote(uint256 _candidateId) public {
        require(votingOpen, "Voting is not open");
        require(!hasVoted[msg.sender], "You have already voted");
        require(_candidateId > 0 && _candidateId <= candidatesCount, "Invalid candidate");

        hasVoted[msg.sender] = true;
        candidates[_candidateId].voteCount++;
        emit Voted(msg.sender, _candidateId);
    }

    function getWinner() public view returns (string memory name, uint256 votes) {
        require(!votingOpen && candidatesCount > 0, "Voting still open");
        uint256 winningId = 1;
        for (uint256 i = 2; i <= candidatesCount; i++) {
            if (candidates[i].voteCount > candidates[winningId].voteCount) {
                winningId = i;
            }
        }
        return (candidates[winningId].name, candidates[winningId].voteCount);
    }
}