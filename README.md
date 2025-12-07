# CodeAlpha Tasks

This repository contains the solutions for the CodeAlpha Internship tasks.

## Tasks Overview

### Task 1: Simple Storage Smart Contract
A basic smart contract to store and update an integer value.
- **Contract**: `contracts/Task1_SimpleStorage/SimpleStorage.sol`
- **Features**: Increment and decrement functionality.

### Task 2: Multi-Send Smart Contract
A smart contract to distribute Ether equally among multiple recipients.
- **Contract**: `contracts/Task2_MultiSend/MultiSend.sol`
- **Features**: Accepts a list of addresses and splits the sent Ether equally.

### Task 3: Polling System Smart Contract
A voting system smart contract.
- **Contract**: `contracts/Task3_PollingSystem/PollingSystem.sol`
- **Features**: Create polls, vote securely, and determine the winner.

## Project Structure

```
├── contracts
│   ├── Task1_SimpleStorage
│   ├── Task2_MultiSend
│   └── Task3_PollingSystem
├── test
│   ├── SimpleStorage.test.js
│   ├── MultiSend.test.js
│   └── PollingSystem.test.js
├── hardhat.config.js
└── package.json
```

## Setup and Testing

1.  **Install Dependencies**:
    ```bash
    npm install
    ```

2.  **Run Tests**:
    ```bash
    npx hardhat test
    ```
