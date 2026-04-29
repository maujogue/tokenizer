# Deploy EvalToken42

Short path: **Remix + MetaMask + Sepolia**. The **first account** you use to click **Deploy** becomes **`admin`** (the only address allowed to call **`mint`** / **`batchMint`** via `onlyAdmin`).

---

## Before you start

- MetaMask on **Sepolia** with some **Sepolia ETH** (e.g. [Google Cloud Sepolia faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)).
- Same Solidity + OpenZeppelin setup as in `code/EvalToken42.sol` so the bytecode matches what you intend to ship.

---

## 1. Compile (Remix)

1. Open [Remix](https://remix.ethereum.org).
2. Add `EvalToken42.sol` (copy from `../code/EvalToken42.sol` in this repo).
3. Resolve **`@openzeppelin/contracts`** for Remix (GitHub / npm / Remix import — same approach you use for local builds).
4. **Solidity Compiler** tab: pick a **0.8.x** version that satisfies `pragma solidity ^0.8.0`.
5. **Compile** `EvalToken42.sol` and fix any errors.

---

## 2. Deploy (Remix)

1. **Deploy & Run Transactions** → **Environment**: **Injected Provider — MetaMask**.
2. Network: **Sepolia**. Account: the one that should be **admin** (e.g. `0xB2908071816FffE74c7d4C2fb258569FfC468fEE`).
3. **Contract**: select `EvalToken42`.
4. Click **Deploy** → confirm in MetaMask.
5. Copy the **contract address** from Remix under **Deployed Contracts**.

`constructor()` does not take parameters; it sets **`admin = msg.sender`** (the deployer).

---

## 3. Verify on a block explorer (optional)

 [Verify and publish](https://sepolia.etherscan.io/verifycontract) your contract on etherscan with the same compiler settings and the **flattened** source (or standard JSON input), matching OpenZeppelin versions.

---

## 4. After deploy

- In the README, record **network** + **contract address** + **owner address**.
- Mint test balances from the **admin** account: **`mint(to, amount)`** for one recipient, or **`batchMint(to[], amounts[])`** for several recipients in one transaction.
