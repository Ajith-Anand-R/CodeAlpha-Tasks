const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("SimpleStorage", function () {
    it("Should return the new value once it's changed", async function () {
        const SimpleStorage = await ethers.getContractFactory("SimpleStorage");
        const simpleStorage = await SimpleStorage.deploy();

        expect(await simpleStorage.value()).to.equal(0);

        await simpleStorage.increment();
        expect(await simpleStorage.value()).to.equal(1);

        await simpleStorage.decrement();
        expect(await simpleStorage.value()).to.equal(0);
    });
});
