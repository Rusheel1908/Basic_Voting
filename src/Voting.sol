// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {
    enum votingStates {
        NOT_STARTED,
        STARTED,
        ENDED
    }

    votingStates public state;
    address public owner;

    mapping(address => bool) public hasVoted;

    struct Candidate {
        string name;
        uint256 count;
    }

    Candidate[] public candidates;

    constructor(string[] memory _names) {
        owner = msg.sender;
        for (uint256 i = 0; i < _names.length; i++) {
            candidates.push(Candidate({name:_names[i],count: 0}));
        }
        state = votingStates.NOT_STARTED;
    }

    event votingStarted();
    event cast_Vote(address indexed voter, uint256 indexed candidateId);
    event votingEnd();

    modifier onlyOwner() {
        require(msg.sender == owner, "not owner");
        _;}
    modifier stateCheck(votingStates _state) {
        require(state == _state, "state not matched");
        _;}

    function startVoting() external onlyOwner stateCheck(votingStates.NOT_STARTED) {
        state = votingStates.STARTED;
        emit votingStarted();}

    function castVote(uint256 _candidateId) external stateCheck(votingStates.STARTED) {
        require(!hasVoted[msg.sender], "Already voted");
        require(_candidateId < candidates.length, "ID not found");
        hasVoted[msg.sender] = true;
        candidates[_candidateId].count++;
        emit cast_Vote(msg.sender, _candidateId);}

    function endVoting() external onlyOwner stateCheck(votingStates.STARTED) {
        state = votingStates.ENDED;
        emit votingEnd();}

    function getVoter(uint256 _candidateId) external view returns (string memory, uint256) {
        require(_candidateId<candidates.length,"Not found");
        Candidate memory candidate = candidates[_candidateId];
        return (candidate.name, candidate.count);}
}
