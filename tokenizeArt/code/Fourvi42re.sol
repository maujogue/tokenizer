// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

/// @title Fourvi42re
/// @notice ERC-721 NFT collection for TokenizeArt; metadata URIs point off-chain (e.g. IPFS); only deployer mints.
/// @dev Inherits ERC721URIStorage so each tokenId has its own tokenURI returning JSON metadata.
contract Fourvi42re is ERC721URIStorage {
    /// @notice Address allowed to call safeMint (set to msg.sender once in constructor).
    address public admin;

    uint256 private _nextTokenId;

    /// @dev Name/symbol include 42 as required by the subject; admin is deployer.
    constructor() ERC721("Fourvi42re", "F42") {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    /// @notice Mints the next sequential token id to `to`, storing `uri` via ERC721 URI storage (e.g. ipfs://... for metadata JSON).
    /// @param to Recipient wallet.
    /// @param uri Full metadata URI compliant with EIP-721 (often JSON resolved by wallets).
    /// @return tokenId The minted id (starts at 0).
    function safeMint(address to, string memory uri) public onlyAdmin returns (uint256 tokenId) {
        tokenId = _nextTokenId;
        _nextTokenId++;
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, uri);
    }
}
