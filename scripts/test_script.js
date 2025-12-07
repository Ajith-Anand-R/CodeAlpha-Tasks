const hre = require("hardhat");

async function main() {
    console.log("Hardhat is working!");
}

main().catch((error) => {
    console.error(error);
    process.exitCode = 1;
});
