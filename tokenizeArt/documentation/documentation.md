# Testing Fourvi42re in Remix IDE

Use this after **compiling** the same [`../code/Fourvi42re.sol`](../code/Fourvi42re.sol) you deployed and connecting **MetaMask** to **Sepolia**.

**This deployment (evaluation):** contract **`0x410D919B942382C749FbAd19695602151bfc1127`**, first mint **`tokenId`** **`0`**, **`tokenURI(0)`** = `ipfs://bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4`. **`admin()`** and **`ownerOf(0)`** should match **`0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5`** if minted to the deployer.

---

## 1. Prerequisites

- [Remix IDE](https://remix.ethereum.org).
- MetaMask on **Sepolia** with **Sepolia ETH**.
- Optional: second account to confirm **non-admin** cannot mint.

---

## 2. Compile and attach

1. Paste `Fourvi42re.sol` in Remix (with working OpenZeppelin imports).
2. **Compile** the contract.
3. **Deploy & Run** → **Injected Provider — MetaMask** → Sepolia.
4. To use this deployment: **At Address** → paste **`0x410D919B942382C749FbAd19695602151bfc1127`** → **At Address**.

---

## 3. Read-only checks (any account)

| Function | Expected |
|----------|----------|
| **`name()`** | `Fourvi42re` |
| **`symbol()`** | `F42` |
| **`admin()`** | `0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5` |
| **`ownerOf(0)`** | `0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5` (if minted to admin) |
| **`tokenURI(0)`** | `ipfs://bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4` |

---

## 4. `safeMint` — admin only

1. Connect MetaMask as **`admin`** (deployer).
2. **`safeMint(to, uri)`**:
   - **`to`**: recipient (hex address).
   - **`uri`**: metadata URI used here: `ipfs://bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4` (pinned **JSON**; see [`../mint/minting.md`](../mint/minting.md)).
3. Confirm in MetaMask. Note the returned **`tokenId`** or call **`ownerOf`** on sequential ids.

**Negative test:** switch to a **non-admin** account and call **`safeMint`**. Should revert **`Not admin`**.

---

## 5. Transfers (optional)

Standard ERC-721: **`approve`** / **`setApprovalForAll`** / **`transferFrom`** / **`safeTransferFrom`** as provided by OpenZeppelin.

---

## 6. Displaying the NFT

- **Etherscan (Sepolia):** [contract `0x410D919B942382C749FbAd19695602151bfc1127`](https://sepolia.etherscan.io/address/0x410D919B942382C749FbAd19695602151bfc1127) → **ERC-721** tab if indexed, or **Read contract** → **`tokenURI(0)`** then open the metadata JSON at `https://ipfs.io/ipfs/bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4`.
- **Testnet marketplaces** (if supported) may ingest `ipfs://` metadata slowly; for a minimal demo, **`ownerOf`** plus an IPFS **gateway** link to the image/metadata is enough.

---

## Quick checklist

| Check | Admin | Other account |
|--------|-------|----------------|
| `safeMint` succeeds | Yes | No (`Not admin`) |
| `ownerOf(0)` matches holder (`0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5` if minted to admin) | Yes | Yes (read-only) |
| `tokenURI(0)` = metadata JSON on IPFS | Yes | Yes |
