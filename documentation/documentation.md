# Testing EvalToken42 in Remix IDE

This guide assumes the token is already deployed on **Sepolia** at:

`0xDC23D0Cb05f22441704C7598829fba446fcBFba6`

If that deployment was built from an older version of `EvalToken42.sol` (e.g. **`requestEvaluation`** / **`completeEvaluation`**), compile and attach to bytecode that matches **this** repo before following **`sendEvalPoint`** steps.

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

There are two **`mint`** overloads (Remix lists both; pick the matching fields):

**Single recipient (usual case)** — **`mint(to, amount)`**

1. Connect MetaMask as **owner**:  
   `0xADD0233f94F3aF089c5Cfbb1aD34Ae547D9cc4f5`
2. **`mint`** with parameters **`address to`** and **`uint256 amount`**  
   - `to`: e.g. the **second** account address (or yourself).  
   - `amount`: integer with **no fractional part** (decimals = 0), e.g. `10`.
3. Submit the transaction; confirm in MetaMask.  
4. **`balanceOf`** on `to` should increase by `amount`.

**Batch (several recipients in one tx)** — **`mint(address[], uint256[])`**

- **`to`**: array of addresses, **`amounts`**: parallel array of whole-token amounts (same length).  
  Example idea: mint `5` to A and `3` to B — pass `to = [addrA, addrB]`, `amounts = [5, 3]`.

**Negative test:** switch MetaMask to the **second** account and call either **`mint`**. The transaction should **revert** with `Not admin` (only the owner can mint).

---

## 7. `sendEvalPoint`

**Requirement:** caller must hold **≥ 1 ET42**, and **`to`** must differ from the caller (no **`approve`** needed—the function calls ERC-20 **`transfer(to, 1)`** internally).

1. Connect as the account that will **send** the point.
2. Call **`sendEvalPoint(to)`** with the recipient address (e.g. evaluator or evaluatee depending on your scenario).
3. **1 ET42** moves from the **caller** to **`to`** via **`transfer`**. No **`mint`**—total supply is unchanged.

**Negative tests:** **0** balance (or any **`transfer`** failure) → revert; **`to == msg.sender`** → revert (`Cannot send to yourself`).

---

## 8. ERC-20 basics (`transfer` / `approve` / `transferFrom`)

- **`transfer`** — send ET42 to another address (standard ERC-20).
- **`approve`** + **`transferFrom`** — optional flow for allowances (same as any ERC-20).

Decimals are **0**, so amounts are whole numbers only.

---

## 9. Quick checklist

| Check | Owner account | Second account |
|--------|---------------|----------------|
| `admin` matches deployer | Yes | Yes (read-only) |
| `mint` succeeds | Yes | No (`Not admin`) |
| `sendEvalPoint` with balance ≥ 1, valid `to` | Yes | Yes |
| `sendEvalPoint` with zero balance | Reverts | Reverts |

This matches testing the **mandatory** behaviour of **EvalToken42** against the **Sepolia** deployment above.
