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
- **testnest** : testing network, no real money. 
- **mainnet** : "live" network, real money
- **gas**: the currency fee to do anything on a blockchain (gas_price * gas = transaction fee)
	- higher price -> faster processing (nodes choose to process blocks that give them more money)
- **hash**: a unique fixed length string -> identifies a piece of data (sha256/ eth-> keccak256)
- **genesis block**: first block of a blockchain (no previous data)
- **block**: list of transactions mined together:
	- block id
	- nounce (number used once solution number)
	- data (transaction rows)
	- previous address 
	- -> hash
- **mining**:  finding a solution to a blockchain problem. for example: finding a hash that starts with 0000. nodes get paid when they find solutions
- **private key**: used with DSA (digitial signature algorithm) to sign an asset
- **public key** used to verify the owner of the same asset, without revealing the private key 
	- ie: I can verify that a content is truthful but I can't replicate the signature
- **node** : single instance of a decentralized system
- **consensus/sybil resistance**: mechanism to agree on the state of the blockchain
	- POW (proof of work): resolve mining challenge (miners get the rewards)
	- POS (proof of stake): ONE node resolves the challenge, others are validating it (validators get the rewards) 99% less power hungry
	- nakamoto: combination  of POW and longest chain rule
	- the bigger the blockchain, the more secure it is
- **sybil attacks**
	- 51% attack: an entity tries to own the majority of the network to fork it 
- **sharding**: separating a blockchain into several blockchain for performance
- **ABI file**: application binary interface (after compilation of .sol), contains a json object with the functions and parameters of a contract

### Links
- [yt tutorial (15hours)](https://www.youtube.com/watch?v=M576WGiDBdQ&list=PLTwiqKOPckq-jVx4kR-yHJQe19SrmYf_i)
- [google cloud faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia): to generate testnet currency
- [etherscan](https://sepolia.etherscan.io/address/0xADD0233f94F3aF089c5Cfbb1aD34Ae547D9cc4f5): block explorer : see details of blockchain transaction
- [metamask](https://app.metamask.io): wallet
- [blockchain demo](https://andersbrownworth.com/blockchain/)

- [token42 etherscan](https://sepolia.etherscan.io/token/0xdc23d0cb05f22441704c7598829fba446fcbfba6)
- [erc-20 specs](https://ethereum.org/developers/docs/standards/tokens/erc-20/)

### How does the blockchain works

### Solana contract coding
- **remix ide** : *compiles* and  deploys contracts.
- **ERC-20**: token standard
- **OpenZeppelin**: open-source platform to create standard smart contracts and dapps
