## NFT-specific notes (Fourvi42re)

**ERC-721** represents **non-fungible** tokens: each `tokenId` is distinct. Wallets and explorers use **`tokenURI(tokenId)`** to fetch **metadata** (usually JSON) that includes **`name`**, **`description`**, and **`image`** (often another IPFS link).

**IPFS** content addressing means the URI `ipfs://<cid>` points at immutable content; if you change the file, the CID changes, so you must **re-pin** and mint a **new** URI (or use a new token).

**Sepolia** is an Ethereum **testnet**: balances are not real ETH on mainnet; faucets give free test ETH for gas.

**Evaluation snapshot (Sepolia):** [**Fourvi42re**](https://sepolia.etherscan.io/address/0x410D919B942382C749FbAd19695602151bfc1127) — check **`ownerOf(0)`**, **`tokenURI(0)`** (`ipfs://bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4`), then resolve [**metadata JSON**](https://ipfs.io/ipfs/bafkreia65m4pzj2n7lvl5jezl7szrisiwbpynk7pzvmo4dpke4b524cke4) and [**image**](https://ipfs.io/ipfs/bafybeihrmfbylb3onbfotp23zkzxnrmc7reixdrsnmvgrgxk7xo2ebinaa) via a gateway.

---

## Why blockchain ?

1. Decentralized (data is replicated and owned on a bunch of nodes)
2. Transparent (data is publicly accessible)
3. Quick and efficient
4. Immutability/security 
	1. can't be tampered with: no supply-chain attacks
	2. (also a problem: if there's a vulnerability, can't easily fix it)
5. remove counterparty risk 
	1. when you have an agreement but the counterparty decides wether or not to fulfill it
6. trust minimized agreement
	1. trust-based -> math based. If-else statements, no human alteration
7. hybrid smart contracts 
	1. oracles -> off-chain computes/data

### Glossary

**Networks & Environments**

- **testnet**: testing network, no real money.
- **mainnet**: "live" network, real money.

**Basic Blockchain Structure**

- **block**: a group of transactions mined together. Contains:
    - block id
    - nonce (number used once; solution number)
    - data (transaction records)
    - previous block’s address/hash
    - resulting hash
- **genesis block**: first block of a blockchain (no previous data).

**Cryptography & Keys**

- **hash**: a unique, fixed-length string that identifies a piece of data (e.g., sha256 for Bitcoin; keccak256 for Ethereum).
- **private key**: used with DSA (digital signature algorithm) to sign an asset.
- **public key**: used to verify the owner of the asset, without revealing the private key (can verify authenticity but not reproduce the signature).

**Nodes & Participation**

- **node**: a single instance participating in a decentralized system.

**Consensus, Security & Attacks**

- **consensus/sybil resistance**: how the blockchain agrees on its current state:
    - **POW (Proof of Work)**: miners solve computational challenges; get rewards.
    - **POS (Proof of Stake)**: a selected node proposes a block; others validate (validators get rewards); much less energy-intensive.
    - **Nakamoto consensus**: combines POW with "longest chain wins" rule.
    - The bigger the blockchain, the more secure it generally is.
- **sybil attacks**: when a single entity tries to control the network by creating many identities or gaining majority stake.
    - **51% attack**: if an entity owns >50% of computational or staking power, it can try to fork or manipulate the network.

**Block Production & Efficiency**

- **mining**: solving a blockchain challenge (e.g., finding a hash with certain leading zeros); nodes get paid when successful.
- **gas**: the fee paid to execute actions on a blockchain (`gas price * gas = transaction fee`).
    - Higher gas prices result in faster processing since miners/prioritizers favor higher-fee transactions.
- **sharding**: splitting a blockchain into multiple parallel chains ("shards") for performance.

**Smart Contracts & Apps**

- **ABI file**: Application Binary Interface, compiled from Solidity (`.sol`); contains a JSON object of contract functions and parameters.
- **remix ide**: a web IDE to *compile* and *deploy* smart contracts; lots of built-in utilities.
- **ERC-20**: the standard interface/specification for fungible tokens, commonly implemented via OpenZeppelin.
- **ERC-721**: the standard for non-fungible tokens—unique `tokenId`s per contract; wallets use **`tokenURI`** for metadata (often JSON on IPFS).
- **OpenZeppelin**: an open-source library and platform to create standard, secure smart contracts and dApps.
- **DAO (Decentralized Autonomous Organization)**: a group of people or entities who govern a project on-chain, usually by code-based voting.
- **DAPP (Decentralized Application)**: any application that runs on a blockchain as its backend.
- **IPFS**: decentralized storage for files. blocks of 256kb linked together. suppports versioning. uses cid to identify blocks.
- **CID**: Content Identifier, a hash of the content.
- **minting**: the process of creating a new token on the blockchain.

### Links

- [yt tutorial (15hours)](https://www.youtube.com/watch?v=M576WGiDBdQ&list=PLTwiqKOPckq-jVx4kR-yHJQe19SrmYf_i)
- [google cloud faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia): to generate testnet currency
- [etherscan (Sepolia)](https://sepolia.etherscan.io): block explorer — see details of blockchain transactions
- [Fourvi42re contract (Sepolia Etherscan)](https://sepolia.etherscan.io/address/0x410D919B942382C749FbAd19695602151bfc1127)
- [metamask](https://app.metamask.io): wallet
- [blockchain demo](https://andersbrownworth.com/blockchain/)
- [erc-721 specs](https://ethereum.org/en/developers/docs/standards/tokens/erc-721/)
- [IPFS docs](https://docs.ipfs.tech/)
- [IPFS yt explainer](https://www.youtube.com/watch?v=5Uj6uR3fp-)
- [pinata](https://pinata.cloud/): pinning service
