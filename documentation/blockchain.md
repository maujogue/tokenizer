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
- **OpenZeppelin**: an open-source library and platform to create standard, secure smart contracts and dApps.
- **DAO (Decentralized Autonomous Organization)**: a group of people or entities who govern a project on-chain, usually by code-based voting.
- **DAPP (Decentralized Application)**: any application that runs on a blockchain as its backend.

### Links
- [yt tutorial (15hours)](https://www.youtube.com/watch?v=M576WGiDBdQ&list=PLTwiqKOPckq-jVx4kR-yHJQe19SrmYf_i)
- [google cloud faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia): to generate testnet currency
- [etherscan](https://sepolia.etherscan.io/address/0xB2908071816FffE74c7d4C2fb258569FfC468fEE): block explorer : see details of blockchain transaction
- [metamask](https://app.metamask.io): wallet
- [blockchain demo](https://andersbrownworth.com/blockchain/)

- [token42 etherscan](https://sepolia.etherscan.io/token/0xEb760E918ECBB45ECb9f5067cB31DBB065D0fcB8)
- [erc-20 specs](https://ethereum.org/developers/docs/standards/tokens/erc-20/)


