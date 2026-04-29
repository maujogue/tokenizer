# Testing EvalToken42 in Remix IDE

This guide assumes the token is already deployed on **Sepolia** at:

`0xDC23D0Cb05f22441704C7598829fba446fcBFba6`

The **owner (admin)** who can **`mint`** is:

`0xADD0233f94F3aF089c5Cfbb1aD34Ae547D9cc4f5`

---

## 1. Prerequisites

- [Remix IDE](https://remix.ethereum.org) in the browser.
- MetaMask with the **Sepolia** network enabled and an account that holds **Sepolia ETH** (e.g. from a [Google Cloud Sepolia faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)).
- Optional: a **second** MetaMask account to test non-owner behaviour (`0xB2908071816FffE74c7d4C2fb258569FfC468fEE` or any other address).

---

## 2. Get the ABI — compile the same contract in Remix

You need the **ABI** that matches the deployed bytecode (source must match what was deployed).

1. Open Remix → **File Explorer**.
2. Create a file (e.g. `contracts/EvalToken42.sol`) and paste the contents of `code/EvalToken42.sol` from this repository.
3. **Solidity Compiler** tab: click **Compile** `EvalToken42.sol`.

---

## 3. Connect MetaMask to Sepolia

1. Remix → **Deploy & Run Transactions**.
2. **Environment**: **Injected Provider — MetaMask**.
3. In MetaMask, select the **Sepolia** network.
4. Confirm the **Account** shown in Remix matches the address you intend to use (owner vs second account).

---

## 4. Attach to the deployed contract (“At Address”)

1. Still in **Deploy & Run Transactions**:
   - **Contract** dropdown: choose `EvalToken42`.
   - In **At Address** field, paste:  
     `0xDC23D0Cb05f22441704C7598829fba446fcBFba6`
   - Click **At Address**.
2. Remix shows an instance under **Deployed Contracts** — expand it to see all public functions and the ERC-20 helpers (`balanceOf`, `transfer`, etc.).

---

## 5. Read-only checks (any account)

With any connected account:

1. **`decimals`** — should return **0** (whole tokens only).
2. **`name`** / **`symbol`** — `EvalToken42` / `ET42`.
3. **`admin`** — should return  
   `0xADD0233f94F3aF089c5Cfbb1aD34Ae547D9cc4f5`  
   (the deployer / minter).
4. **`balanceOf`** — enter an address (e.g. your own) and call to see **ET42** balance (not ETH).

---

## 6. `mint` — only the owner

1. Connect MetaMask as **owner**:  
   `0xADD0233f94F3aF089c5Cfbb1aD34Ae547D9cc4f5`
2. **`mint(to, amount)`**  
   - `to`: e.g. the **second** account address (or yourself).  
   - `amount`: integer with **no fractional part** (decimals = 0), e.g. `10`.
3. Submit the transaction; confirm in MetaMask.  
4. **`balanceOf`** on `to` should increase by `amount`.

**Negative test:** switch MetaMask to the **second** account and call **`mint`** again. The transaction should **revert** with `Not admin` (only the owner can mint).

---

## 7. `requestEvaluation`

**Requirement:** caller must hold **at least 1 ET42**.

1. Ensure the connected account has balance **≥ 1** (owner can `mint` to that account first).
2. Connect as that account.
3. Call **`requestEvaluation`** (no arguments).
4. One **1 ET42** is **burned** from the caller.  
5. Check **`balanceOf`** for the caller — it should decrease by **1**.

**Negative test:** account with **0** ET42 → **`requestEvaluation`** should revert (`Not enough tokens`).

---

## 8. `completeEvaluation`

1. Call **`completeEvaluation`** from any account that can pay gas.
2. The contract **mints 1 ET42** to **`msg.sender`** (the caller), not via `mint` / admin.

Use this to demonstrate the exact on-chain behaviour during your defense; if you treat this as a bug for a real system, say so in the README and document who is expected to call it in your scenario.

---

## 9. ERC-20 basics (`transfer` / `approve` / `transferFrom`)

- **`transfer`** — send ET42 to another address (standard ERC-20).
- **`approve`** + **`transferFrom`** — optional flow for allowances (same as any ERC-20).

Decimals are **0**, so amounts are whole numbers only.

---

## 10. Quick checklist

| Check | Owner account | Second account |
|--------|---------------|----------------|
| `admin` matches deployer | Yes | Yes (read-only) |
| `mint` succeeds | Yes | No (`Not admin`) |
| `requestEvaluation` with balance ≥ 1 | Yes | Yes |
| `requestEvaluation` with balance 0 | Reverts | Reverts |
| `completeEvaluation` mints 1 to caller | Yes | Yes |

This matches testing the **mandatory** behaviour of **EvalToken42** against the **Sepolia** deployment above.
