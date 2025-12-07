// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract MultiSend {
    function sendEther(address[] memory recipients) public payable {
        require(recipients.length > 0, "No recipients provided");
        require(msg.value > 0, "No Ether sent");

        uint256 amountPerRecipient = msg.value / recipients.length;
        require(amountPerRecipient > 0, "Amount per recipient is too small");

        for (uint256 i = 0; i < recipients.length; i++) {
            (bool success, ) = recipients[i].call{value: amountPerRecipient}("");
            require(success, "Transfer failed");
        }
    }
}
