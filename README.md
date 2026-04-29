# EvalToken42 (ET42)

[Template — one sentence: what this token is for in your own words.]

## Deployment (Sepolia)

| | |
|---|---|
| **Network** | Sepolia (Ethereum testnet) |
| **Contract** | `0xDC23D0Cb05f22441704C7598829fba446fcBFba6` |
| **Explorer** | [View on Sepolia Etherscan](https://sepolia.etherscan.io/token/0xDC23D0Cb05f22441704C7598829fba446fcBFba6) |

The **deployer / owner** (`admin` in the contract) is:

`0xADD0233f94F3aF089c5Cfbb1aD34Ae547D9cc4f5`

Only that address can call **`mint`** (`onlyAdmin`). Everyone can call **`requestEvaluation`** and **`completeEvaluation`** subject to the functions’ own rules (see `code/EvalToken42.sol`).

## How we set up wallets and testnet ETH

We created **two MetaMask accounts** for this project:

1. **Owner (admin)** — `0xADD0233f94F3aF089c5Cfbb1aD34Ae547D9cc4f5`  
   Used to deploy the contract and to **`mint`** tokens.

2. **Second account** — `0xB2908071816FffE74c7d4C2fb258569FfC468fEE`  
   Used to test behaviour as a **non-owner** (e.g. mint must revert, transfers, `requestEvaluation` / `completeEvaluation`).

We used the **[Google Cloud Sepolia faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)** (and/or other Sepolia faucets if needed) to receive **Sepolia ETH** for gas. No real funds were required.

## [Template] Design choices

Fill in short paragraphs (bullet points are fine):

- **[Template] Blockchain / network** — Why Ethereum Sepolia (or another chain) instead of alternatives.
- **[Template] Token standard** — ERC-20 via OpenZeppelin; why reuse a standard implementation.
- **[Template] Name and ticker** — Why “EvalToken42” / “ET42” and how that matches the subject constraint (“42” in the name).
- **[Template] Decimals** — Why `decimals() == 0` (whole units only, etc.).
- **[Template] Roles** — Who is `admin`, what they can do, what any other user can do.
- **[Template] Evaluation flow** — What burning 1 token on `requestEvaluation` and minting on `completeEvaluation` mean in your scenario.

## [Template] Security & trust model

- **[Template]** Who you trust (e.g. only the admin for supply increases via `mint`).
- **[Template]** Known limitations — e.g. who can call `completeEvaluation` and what that implies for a real deployment.
- **[Template]** What you would do differently on mainnet (audits, timelocks, etc.) — optional but good for defense.

## Repository layout

- `code/` — Solidity source (`EvalToken42.sol`).
- `deployment/` — How to compile and deploy (`DEPLOY.md`).
- `documentation/` — How to exercise the contract in Remix (`documentation.md`) and general notes (`blockchain.md`).

## Further reading

- Testing in Remix: [`documentation/documentation.md`](documentation/documentation.md)
- Compile & deploy: [`deployment/DEPLOY.md`](deployment/DEPLOY.md)
- Blockchain basics and glossary: [`documentation/blockchain.md`](documentation/blockchain.md)
