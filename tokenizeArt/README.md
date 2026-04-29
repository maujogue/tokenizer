# Fourvi42re (F42)

**Fourvi42re** is an **ERC-721** NFT on a **testnet**, with **artwork** and **metadata** on **IPFS**, and ownership visible through **`ownerOf`** on a block explorer. Once the contract is deployed, **no one can rewrite mint history** or pretend a mint did not happen—the network holds the record, not a single operator.

Ownership and **`tokenURI`** can be verified independently: the contract and IPFS CIDs are the source of truth. The contract uses an **`admin`** address for **`safeMint`** (see below)—the only privileged role. Transfers and **`safeMint`** calls are **on-chain**, so the **audit trail** for token ids is public.

---

## Deployment (Sepolia)

|              |                                                                                                              |
| ------------ | ------------------------------------------------------------------------------------------------------------ |
| **Network**  | Sepolia (Ethereum testnet)                                                                                   |
| **Contract** | `0x410D919B942382C749FbAd19695602151bfc1127`                                                                 |
| **Explorer** | [View on Sepolia Etherscan](https://sepolia.etherscan.io/address/0x410D919B942382C749FbAd19695602151bfc1127) |

The **deployer / owner** (`admin` in the contract) is:

`0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5`

Only that address can **`safeMint`** (`onlyAdmin`): **`safeMint(to, uri)`** mints the next **`tokenId`** and stores **`uri`**. For the mint I documented here, **`uri`** is **`ipfs://bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4`** (pinned **metadata JSON**, not the raw image). The JSON points at the PNG on IPFS; details are in [`mint/minting.md`](mint/minting.md).

The pinned **image** is **`ipfs://bafybeihrmfbylb3onbfotp23zkzxnrmc7reixdrsnmvgrgxk7xo2ebinaa`** (`lyon.png`). Gateway examples if you prefer HTTPS: `https://ipfs.io/ipfs/bafybeihrmfbylb3onbfotp23zkzxnrmc7reixdrsnmvgrgxk7xo2ebinaa`, `https://ipfs.io/ipfs/bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4`.

---

## How I set up wallets and testnet ETH

I created **two MetaMask accounts** for this project:

1. **Owner (admin)** — `0xaDd0233f94f3AF089C5cfBb1ad34AE547d9Cc4f5`  
   I used this account to **deploy** the contract and to **`safeMint`** the NFT.

2. **Second account** — a **different** MetaMask address from the owner (not listed here).  
   I used this to test behaviour as a **non-admin** (e.g. **`safeMint`** must revert, plus optional transfers).

I used the **[Google Cloud Sepolia faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)** to get **Sepolia ETH** for gas. No real money was required. (once a day per google account and per address though)

---

## Design choices

- **Blockchain / network** — **Ethereum Sepolia**: visible on **Etherscan**, mature tooling (Remix, MetaMask), and **testnet** ETH only (no mainnet funds).

- **Token standard** — **ERC-721** with **OpenZeppelin** **`ERC721URIStorage`** so each **`tokenId`** has its own **`tokenURI`** (IPFS metadata JSON), compatible with wallets and explorers.

- **Name and symbol** — **Fourvi42re** / **F42** ties the piece to **Fourvière + Lyon** and includes **42** in the collection name.

- **Metadata & image** — Artist **`maujogue`** (intra) is in [`mint/metadata.json`](mint/metadata.json). **[`lyon.png`](lyon.png)** includes **42** visibly in the artwork.

- **Roles** — **`admin`** is the deployer. Only **`admin`** can **`safeMint`**. There is no public mint: minting is admin-only by design.

- **Remix** — **Remix IDE** was used to compile and deploy: browser-based, integrates well with MetaMask, and fits a single-contract workflow.

- **MetaMask** — Wallet for Sepolia transactions and **Injected Provider** in Remix.

---

## Security & trust model

- **What I trust today** — I trust **`admin`** only for **creating new NFTs** via **`safeMint`**. Everybody can verify **who owns which `tokenId`** and follow **`tokenURI`** to IPFS metadata.

- **Mainnet** — For production, this design would need a fuller security review, upgrade or migration strategy if required, and explicit metadata and supply policy.

---

## Repository layout

- `code/` — Solidity source (`Fourvi42re.sol`).
- `deployment/` — How to compile and deploy (`DEPLOY.md`).
- `mint/` — IPFS workflow, metadata template, mint steps (`minting.md`).
- `documentation/` — Remix testing (`documentation.md`) and general notes (`blockchain.md`).

---

## Further reading

- Testing in Remix: [`documentation/documentation.md`](documentation/documentation.md)
- Compile & deploy: [`deployment/DEPLOY.md`](deployment/DEPLOY.md)
- Mint & metadata: [`mint/minting.md`](mint/minting.md)
- Blockchain basics and glossary: [`documentation/blockchain.md`](documentation/blockchain.md)
