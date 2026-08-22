// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Voting} from "../src/Voting.sol";

contract VotingTest is Test {
    Voting voting;
    address voter1 = address(1);
    address voter2 = address(2);

    function setUp() public {
        string[] memory names = new string[](2);
        names[0] = "Rusheel";
        names[1] = "Bob";
        voting = new Voting(names);
    }

    function testStartVoting() public {
        voting.startVoting();
        assertEq(uint256(voting.state()), 1);
    }

    function testCount() public {
        voting.startVoting();
        vm.prank(voter1);
        voting.castVote(0);
        (, uint256 _count) = voting.getVoter(0);
        assertEq(_count, 1);
    }

    function testVotingTwice() public {
        voting.startVoting();
        vm.startPrank(voter1);
        voting.castVote(0);
        vm.expectRevert("Already voted");
        voting.castVote(0);
        vm.stopPrank();
    }

    function testEndVoting() public {
        voting.startVoting();
        voting.endVoting();
        assertEq(uint256(voting.state()), 2);
    }
}
