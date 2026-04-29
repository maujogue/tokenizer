# Minting Fourvi42re

This document is the **concrete mint pipeline we ran**: **IPFS pinning with Pinata**, metadata aligned with [`metadata.json`](metadata.json), **Remix** on **Sepolia**, then **`safeMint`**. Project overview and rationale live in [`README.md`](../README.md); Remix compiler/deploy specifics are in [`../deployment/DEPLOY.md`](../deployment/DEPLOY.md).

---

## Snapshot (what on-chain / IPFS show today)

|                             |                                                                                                                                                                             |
| --------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Network**                 | Sepolia                                                                                                                                                                     |
| **Contract (`Fourvi42re`)** | `0x410D919B942382C749FbAd19695602151bfc1127`                                                                                                                                |
| **`admin` mint wallet**     | `0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5`                                                                                                                                |
| **First mint**              | **`tokenId` `0`** → **`ownerOf(0)`** above address when minted to **`admin`**                                                                                               |
| **PNG on IPFS**             | CID **`bafybeihrmfbylb3onbfotp23zkzxnrmc7reixdrsnmvgrgxk7xo2ebinaa`** → `ipfs://bafybeihrmfbylb3onbfotp23zkzxnrmc7reixdrsnmvgrgxk7xo2ebinaa` ([`../lyon.png`](../lyon.png)) |
| **Metadata JSON on IPFS**   | CID **`bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4`** → **`tokenURI(0)`** = `ipfs://bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4`            |

Gateways for demos: `https://ipfs.io/ipfs/<cid>` (metadata vs image use different CIDs above).

---

## Process we followed (order matters)

### 1. Wallet & gas

- **MetaMask** on **Ethereum Sepolia**.
- **Sepolia ETH** from the [Google Cloud Sepolia faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia) (gas for deploy + mint).

### 2. Pin the image (Pinata)

We used **[Pinata](https://pinata.cloud/)** (browser upload).

1. **Files** → upload **[`../lyon.png`](../lyon.png)**.
2. Copy the **CID** Pinata shows after upload (`bafy…` here).
3. Asset link format: **`ipfs://`** + that CID (matches the **Image** row in the snapshot table).

### 3. Build & pin metadata JSON

1. Start from [`metadata.json`](metadata.json): **`name`** / **`description`** include the assignment cues; **`image`** must be **`ipfs://<image CID>`** for the PNG; **`properties` / `attributes`** carry artist **`maujogue`** (intra login).
2. Save as e.g. **`fourvi42re.json`** locally (same fields as the template if nothing changes except your own CIDs).
3. Upload that **JSON file** to Pinata → copy the **new CID** — this is **`metadata CID`**, **not** the image CID.
4. Contract **`uri`** argument is **`ipfs://<metadata CID>`** — i.e. **`ipfs://bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4`** for our mint.

Sanity check in a browser: `https://ipfs.io/ipfs/bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4` should return JSON whose **`image`** points at the PNG CID.

### 4. Deploy contract (Remix)

Follow **[`../deployment/DEPLOY.md`](../deployment/DEPLOY.md)**: compile **[`../code/Fourvi42re.sol`](../code/Fourvi42re.sol)** with OpenZeppelin imports resolved, **Injected Provider — MetaMask**, deploy on Sepolia. **`admin`** = deployer **`msg.sender`**.

### 5. Mint (`safeMint`)

In Remix, on the **deployed** contract instance (or **At Address** with `0x410D919B942382C749FbAd19695602151bfc1127`):

- **`safeMint(to, uri)`**
  - **`to`**: recipient — we used **`0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5`** (same as **`admin`** for this submission).
  - **`uri`**: **`ipfs://bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4`** (metadata JSON only).

First mint yields **`tokenId` `0`**.

### 6. Verify on Etherscan

[Fourvi42re — Read contract](https://sepolia.etherscan.io/address/0x410D919B942382C749FbAd19695602151bfc1127#readContract): **`tokenURI(0)`**, **`ownerOf(0)`**, **`admin()`**.

---

## Why pinning matters (short)

IPFS content is addressed by **CID** (hash). The contract only stores the **`ipfs://…`** string; bytes live off-chain. A **pinning** service keeps that CID reachable so gateways and wallets can fetch JSON + image. No pin → links can go stale. Deploy/mint transactions pay **gas**; pinning is separate from Ethereum storage.

---

## Checklist

| Step                                   | What to verify                                                                                                                             |
| -------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| Image shows **42**                     | Open image gateway URL from snapshot                                                                                                       |
| Artist **`maujogue`**                  | In JSON at metadata CID / [`metadata.json`](metadata.json)                                                                                 |
| **`tokenURI(0)`** is JSON, not raw PNG | String must be **`ipfs://`** + **metadata** CID                                                                                            |
| **`ownerOf(0)`**                       | Matches mint **`to`** ([Etherscan **Read**](https://sepolia.etherscan.io/address/0x410D919B942382C749FbAd19695602151bfc1127#readContract)) |
