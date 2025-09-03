// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "forge-std/Test.sol";
import "../src/DAO.sol";

contract DAOTest is Test {
    DAO dao;
    address owner;
    address addr1;

    function setUp() public {
        // Deploy contract
        dao = new DAO();

        // Setup accounts
        owner = address(this);
        addr1 = address(0x1);

        // Give addr1 some ETH
        vm.deal(addr1, 1 ether);
    }

    function testDepositUpdatesVotingPower() public {
        // Act as addr1
        vm.prank(addr1);
        dao.deposit{value: 0.001 ether}();

        // Assert
        assertEq(dao.votingPower(addr1), 0.001 ether);
    }

    function testCreateProposal() public {
        // Deposit first
        vm.prank(addr1);
        dao.deposit{value: 0.001 ether}();

        // Create proposal
        vm.prank(addr1);
        dao.createProposal("Test Proposal");

        // Read back
        (
            string memory description,
            uint256 deadline,
            uint256 yesVotes,
            uint256 noVotes,
            bool executed,
            address proposer
        ) = dao.proposals(0);

        // Assert
        assertEq(description, "Test Proposal");
        assertEq(proposer, addr1);
        assertEq(yesVotes, 0);
        assertEq(noVotes, 0);
        assertEq(executed, false);
        assertGt(deadline, block.timestamp);
    }
}
