// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/// @notice Imports ERC721 from openzeppelin contracts.
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";

/// @author MichealKing (@BuildsWithKing)
/// @title BasicNFT.

contract BasicNFT is ERC721 {
    /// @notice Records the total token in existence.
    uint256 private s_tokenCounter;

    /// @notice Maps tokenId to URI
    mapping(uint256 tokenId => string URI) private s_tokenIdToURI;

    /// @dev Initializes the contract with Dogie as token name and DOG as symbol.
    constructor() ERC721("Dogie", "DOG") {
        // Set token counter to zero at deployment.
        s_tokenCounter = 0;
    }

    /// @notice Mints NFT with tokenURI to the caller.
    /// @dev TokenURI The CID with the link "ipfs://" from IPFS.
    /// @param _tokenURI The token uniform resource identifier.
    function mintNFT(string memory _tokenURI) public {
        // Increment token counter.
        unchecked {
            ++s_tokenCounter;
        }

        // The new Token id.
        uint256 tokenId = s_tokenCounter;
        s_tokenIdToURI[tokenId] = _tokenURI;

        // Mint token with new Id to caller.
        _safeMint(msg.sender, tokenId);
    }

    /// @notice Returns URI of the token id.
    /// @dev Overrides the tokenURI function from openzeppelin.
    /// @param tokenId The token's Id.
    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        return s_tokenIdToURI[tokenId];
    }
}
