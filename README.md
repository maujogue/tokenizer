# EvalToken42 (ET42)

I built **EvalToken42** as a small experiment in bringing **42-style evaluation mechanics** onto a public blockchain. My goal was to make **everything traceable on-chain**: mints and transfers are visible on a block explorer instead of living in a single internal system at 42central. Once the contract is deployed, **no one can rewrite that history** or pretend a transaction did not happen—the network holds the record, not one company or one server I control.

In a full vision, issuing new evaluation capacity would not depend on trusting a lone operator for *every* step; the rules are fixed in code and the **shared ledger** is what participants rely on. In this student version I still use an **`admin`** address for **`mint`** (see below): that is the main centralized parameter that remains. Everything students do with their balances **`sendEvalPoint`**, **`transfer`**, etc. still unfolds **on-chain**, so the **audit trail** is public.

---

## Deployment (Sepolia)

| | |
|---|---|
| **Network** | Sepolia (Ethereum testnet) |
| **Contract** | `0xDC23D0Cb05f22441704C7598829fba446fcBFba6` |
| **Explorer** | [View on Sepolia Etherscan](https://sepolia.etherscan.io/token/0xDC23D0Cb05f22441704C7598829fba446fcBFba6) |

The **deployer / owner** (`admin` in the contract) is:

`0xADD0233f94F3aF089c5Cfbb1aD34Ae547D9cc4f5`

Only that address can call **`mint`** (`onlyAdmin`). **`mint`** comes in two forms: **`mint(to, amount)`** for a single recipient, or **`mint(to[], amounts[])`** for batch minting. Any account with **≥ 1 ET42** can call **`sendEvalPoint`** (it uses ERC-20 **`transfer`** for **1** token; see `code/EvalToken42.sol`).

---

## How I set up wallets and testnet ETH

I created **two MetaMask accounts** for this project:

1. **Owner (admin)** — `0xADD0233f94F3aF089c5Cfbb1aD34Ae547D9cc4f5`  
   I used this account to **deploy** the contract and to **`mint`** tokens.

2. **Second account** — `0xB2908071816FffE74c7d4C2fb258569FfC468fEE`  
   I used this to test behaviour as a **non-owner** (e.g. **`mint`** must revert, plus transfers, **`sendEvalPoint`**).

I used the **[Google Cloud Sepolia faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)** to get **Sepolia ETH** for gas. No real money was required. (once a day per google account and per address though)

---

## Design choices

- **Blockchain / network** — I chose **Ethereum Sepolia** so the token is visible on **Etherscan**, tooling (Remix, MetaMask) is mature, and I stay on a **testnet** as required by the subject (no real funds).

- **Token standard** — I implemented an **ERC-20** with **OpenZeppelin** because why reinvent something that is standard and used by wallets and explorers already.

- **Name and ticker** — **EvalToken42** / **ET42** links the token to **evaluations** and it was required by the subject to include 42 in them.

- **Decimals** — I set **`decimals()` to `0`** so balances are **whole tokens** only. simple to reason about when 1 token represents one “evaluation point" as opposed to a 18-decimals number by default.

- **Roles** — **`admin`** is the deployer. Only **`admin`** can **`mint`** (single-recipient **`mint(to, amount)`** or batch **`mint(address[],uint256[])`**). Any holder with a sufficient balance can call **`sendEvalPoint(to)`** to move **1 ET42** to another address using standard ERC-20 **`transfer`** under the hood. Ideally, we would have implemented multi-sign but it was more difficult.

- **Evaluation flow** — **`sendEvalPoint`** is the dedicated “evaluation point” transfer: **1 ET42** from the caller to **`to`**, implemented as **`transfer(to, 1)`** (no allowance step). Supply only changes through **`mint`**, not through **`sendEvalPoint`**.

- **remix ide** — I used remix ide to compile and deploy the contract. It's a web-ide that's feature packed for begginers and allows us to easily test/deploy without code. Could have used hardhat/brownie/ape/web3 or other similar code libraries for web3 development.

- **MetaMask** — I used metaMask because it connects easily to remix and is probably the most used wallet in the world.

---

## Security & trust model

- **What I trust today** — I trust **`admin`** only for **creating supply** via **`mint`**. Everybody can verify **who holds how many ET42** and **which burns/mints** occurred.

- **Mainnet** — I would not ship this logic to mainnet without a better understanding of security and how to ammend smart contracts when deployed. Governance should also be improved so that the admin is not the only one who can mint, and we implement DAO (decentralized autonomous organization) for making any decision democratically.

---

## Repository layout

- `code/` — Solidity source (`EvalToken42.sol`).
- `deployment/` — How to compile and deploy (`DEPLOY.md`).
- `documentation/` — Remix testing (`documentation.md`) and general notes (`blockchain.md`).

---

## Further reading

- Testing in Remix: [`documentation/documentation.md`](documentation/documentation.md)
- Compile & deploy: [`deployment/DEPLOY.md`](deployment/DEPLOY.md)
- Blockchain basics and glossary: [`documentation/blockchain.md`](documentation/blockchain.md)
