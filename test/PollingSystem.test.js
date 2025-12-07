const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("PollingSystem", function () {
    let PollingSystem, pollingSystem, owner, addr1, addr2;

    beforeEach(async function () {
        [owner, addr1, addr2] = await ethers.getSigners();
        PollingSystem = await ethers.getContractFactory("PollingSystem");
        pollingSystem = await PollingSystem.deploy();
    });

    it("Should create a poll", async function () {
        await pollingSystem.createPoll("Test Poll", ["Option A", "Option B"], 3600);
        const poll = await pollingSystem.polls(1);
        expect(poll.title).to.equal("Test Poll");
    });

    it("Should allow voting and determine winner", async function () {
        await pollingSystem.createPoll("Test Poll", ["Option A", "Option B"], 3600);

        await pollingSystem.connect(addr1).vote(1, 0); // Vote for Option A
        await pollingSystem.connect(addr2).vote(1, 1); // Vote for Option B

        // Fast forward time
        await ethers.provider.send("evm_increaseTime", [3601]);
        await ethers.provider.send("evm_mine");

        // It's a tie
        const [winner, votes] = await pollingSystem.getWinner(1);
        expect(winner).to.equal("Tie");
        expect(votes).to.equal(1);
    });
});
