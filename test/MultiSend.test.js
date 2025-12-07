const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("MultiSend", function () {
    it("Should send ether equally to recipients", async function () {
        const [owner, addr1, addr2, addr3] = await ethers.getSigners();
        const MultiSend = await ethers.getContractFactory("MultiSend");
        const multiSend = await MultiSend.deploy();

        const recipients = [addr1.address, addr2.address, addr3.address];
        const amountToSend = ethers.parseEther("3");

        await expect(multiSend.sendEther(recipients, { value: amountToSend }))
            .to.changeEtherBalances(
                [addr1, addr2, addr3],
                [ethers.parseEther("1"), ethers.parseEther("1"), ethers.parseEther("1")]
            );
    });
});
