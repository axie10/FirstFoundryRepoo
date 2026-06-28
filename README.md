# 🧮 Calculator Smart Contract

A smart contract written in Solidity that implements basic arithmetic operations with access control, event emission, and a full test suite built with Foundry.

---

## 📋 Overview

This project serves as a foundational exercise in Solidity development, covering key concepts such as:

- State variables and constructors
- Access control with custom modifiers
- Event emission
- Unit testing with Foundry (`forge test`)
- Fuzz testing with random inputs
- Transaction revert testing with `vm.expectRevert()`
- Address impersonation with `vm.prank()`

---

## 📄 Contract — `Calculator.sol`

### State Variables

| Variable | Type | Description |
|---|---|---|
| `result` | `uint256` | Stores the current result, initialized in the constructor |
| `admin` | `address` | Address with elevated privileges (required for Division) |

### Events

| Event | Parameters | When is emitted |
|---|---|---|
| `EventEmitNumber` | `num1_`, `num2_`, `result_`, `nameOperation` | After every arithmetic operation |

### Modifiers

| Modifier | Description |
|---|---|
| `OnlyAdmin` | Restricts function execution to the `admin` address |

### Functions

| Function | Access | Description |
|---|---|---|
| `Addition(num1_, num2_)` | Public | Returns `num1_ + num2_` |
| `Substraction(num1_, num2_)` | Public | Returns `num1_ - num2_` |
| `Multiplier(num1_, num2_)` | Public | Returns `num1_ * num2_` |
| `Division(num1_, num2_)` | OnlyAdmin | Returns `num1_ / num2_` — restricted to admin |

> **Note:** `Division` uses the `OnlyAdmin` modifier — only the address set as `admin` in the constructor can call it. Solidity automatically reverts division by zero.

---

## 🧪 Test Suite — `CalculatorTest.t.sol`

The test suite uses **Foundry** and covers both unit tests and fuzz tests.

### Setup

```solidity
function setUp() public {
    admin = vm.addr(1);  // Generates a deterministic test address
    calculator_ = new Calculator(result, admin);
}
```

`setUp()` runs before every test, deploying a fresh instance of the contract.

### Unit Tests

| Test | Description |
|---|---|
| `testCheckFirstResultado` | Verifies the initial result set in the constructor |
| `testCheckAddition` | Tests correct addition result |
| `testCheckSubstraction` | Tests correct subtraction result |
| `testCheckMultiplier` | Tests correct multiplication result |
| `testCheckMultiplierForLargeNumber` | Expects revert on `uint256` overflow |
| `testCheckDivision` | Tests division using `vm.prank(admin)` to pass the modifier |
| `testCheckDivisionNotImperson` | Expects revert when called without admin privileges |
| `testCheckDivisionRevert` | Expects revert when called from a non-admin address |
| `testCheckDivisionRevertZero` | Expects revert on division by zero |

### Fuzz Tests

| Test | Description |
|---|---|
| `testFuzzingDivision` | Random inputs — handles division by zero gracefully |
| `testFuzzingMultiplier` | Random inputs bounded to `uint128.max` to avoid overflow |

### Key Foundry Cheatcodes Used

| Cheatcode | Description |
|---|---|
| `vm.addr(n)` | Generates a deterministic address from a private key index |
| `vm.prank(address)` | Spoofs `msg.sender` for the **next** call only |
| `vm.expectRevert()` | Asserts that the next call reverts |
| `bound(value, min, max)` | Constrains a fuzz input to a valid range |

---

## 🚀 Getting Started

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation) installed

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

### Installation

```bash
git clone <your-repo-url>
cd calculator
forge install
```

### Compile

```bash
forge build
```

### Run Tests

```bash
# Run all tests
forge test

# Run with detailed output
forge test -vvvv

# Run a specific test
forge test --match-test testCheckDivision

# Run with gas report
forge test --gas-report
```

---

## 🔑 Key Concepts Practiced

**Access Control** — The `OnlyAdmin` modifier restricts the `Division` function so only the designated admin address can execute it. Any other caller triggers an automatic revert.

**Event Emission** — Every operation emits `EventEmitNumber`, providing an on-chain log of the inputs, result, and operation name. This is useful for off-chain listeners and dApp frontends.

**Overflow Protection** — Solidity `^0.8.0` has built-in overflow/underflow protection. The large number test in `testCheckMultiplierForLargeNumber` confirms this behaviour triggers a revert automatically.

**Fuzz Testing** — Foundry automatically generates hundreds of random inputs for fuzz tests. Using `bound()` in `testFuzzingMultiplier` prevents false positives from overflow, while `testFuzzingDivision` handles the edge case of division by zero with `vm.expectRevert()`.

---

## 📦 Tech Stack

| Tool | Version | Purpose |
|---|---|---|
| Solidity | `^0.8.30` | Smart contract language |
| Foundry | Latest | Compile, test, deploy |
| Forge | Latest | Testing framework |

---