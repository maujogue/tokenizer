# Deploy Fourvi42re

Short path: **Remix IDE + MetaMask + Sepolia**. The **first account** used to click **Deploy** becomes **`admin`** (the only address allowed to **`safeMint`**).

---

## Before you start

- MetaMask on **Ethereum Sepolia** with some **Sepolia ETH** (e.g. [Google Cloud Sepolia faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)).
- Solidity **^0.8.x** compatible with **`Fourvi42re.sol`** and pinned **OpenZeppelin** version you compile against.

---

## 1. Resolve OpenZeppelin (Remix)

[`Fourvi42re.sol`](../code/Fourvi42re.sol) imports `@openzeppelin/contracts/...`. In Remix, either:

1. Use **npm imports** if your Remix workspace loads dependencies (recommended: match the version you intend to verify later), or  
2. Paste or import from the OpenZeppelin GitHub URL for the same major version, e.g.:  
   `https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/...` (adjust version to match bytecode).

Then ensure the import paths used in the file resolve (you may need a `contracts` remix layout mirroring `@openzeppelin/contracts`).

---

## 2. Compile (Remix)

1. Open [Remix](https://remix.ethereum.org).
2. Add `Fourvi42re.sol` (copy from `../code/Fourvi42re.sol`).
3. **Solidity Compiler** tab: choose a compiler that satisfies **`pragma solidity ^0.8.0`**.
4. **Compile** `Fourvi42re.sol` and fix errors (imports / version pin).

---

## 3. Deploy (Remix)

1. **Deploy & Run Transactions** → **Environment**: **Injected Provider — MetaMask**.
2. Network: **Sepolia**. Account: the wallet that should be **`admin`**.
3. **Contract**: select `Fourvi42re`.
4. **Deploy** (no constructor arguments) → confirm in MetaMask.
5. Copy the **contract address** from Remix under **Deployed Contracts**.

`constructor()` sets **`admin = msg.sender`**.

---

## 4. After deploy — mint

1. Pin your **image** and **metadata JSON** to IPFS (see [`../mint/minting.md`](../mint/minting.md)); obtain `ipfs://...` URIs.
2. Call **`safeMint(to, uri)`** as **`admin`**:
   - **`to`**: recipient (your address or another test account).
   - **`uri`**: metadata JSON URI (must be the **metadata** file, not the raw PNG), e.g. `ipfs://Qm...` for the JSON.
3. Save **network**, **contract address**, **token id**, and **IPFS CIDs** in the root [`README.md`](../README.md).

---

## Recorded deployment (Sepolia) — evaluation snapshot

| Field | Value |
|-------|--------|
| **Contract** | `0x410D919B942382C749FbAd19695602151bfc1127` |
| **`admin`** | `0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5` |
| **`tokenId` (first mint)** | `0` |
| **`ownerOf(0)`** (if minted to admin) | `0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5` |
| **Metadata `tokenURI`** | `ipfs://bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4` |
| **Image (in metadata)** | `ipfs://bafybeihrmfbylb3onbfotp23zkzxnrmc7reixdrsnmvgrgxk7xo2ebinaa` |

---

## 5. Verify on Etherscan (optional)

 [Verify and publish](https://sepolia.etherscan.io/verifycontract) on Sepolia with the same compiler + OZ version. Use standard JSON input or flattened source if required.

---

## 6. Negative test

Connect MetaMask as a **non-admin** account and call **`safeMint`**. The transaction should **revert** with `Not admin`.
