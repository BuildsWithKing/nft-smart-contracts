// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract MoodNFT is ERC721 {
    // ====================================== Errors ===================================================
    /// @notice Thrown when caller is not the token owner or the approved.
    error MoodNFT__OnlyNFTOwnerAndApprovedCanFlipMood(uint256 tokenId);
    // ====================================== Enums ====================================================
    enum Mood {
        HAPPY,
        SAD
    }
    // ===================================== State Variables ===========================================
    /// @notice Records the total token in existence.
    uint256 private s_tokenCounter;

    string private s_sadSvgImageURI;
    string private s_happySvgImageURI;

    /// @notice Maps tokenId to mood. 
    mapping(uint256 tokenId => Mood) private s_tokenIdToMood;

    // ====================================== Constructor ===============================================
    /// @notice Initializes the contract with Mood NFT as token name and MNFT as symbol.
    /// @dev The image URI shows what the image looks like, its not the token URI which describes everything about the token.
    /// @param sadSvgImageURI The sad image URI.
    /// @param happySvgImageURI The happy image URI.
    constructor(string memory sadSvgImageURI, string memory happySvgImageURI) ERC721("Mood NFT", "MNFT") {
        s_sadSvgImageURI = sadSvgImageURI;
        s_happySvgImageURI = happySvgImageURI;

        s_tokenCounter = 0;
    }
    // ======================================= Internal Pure functions ===================================
    /// @notice Returns the base URI. 
    function _baseURI() internal pure override returns (string memory) {
        return "data:application/json;base64,";
    }

    // ======================================= Public Write Functions ====================================
    /// @notice Mints NFT based on caller's mood to the caller.
    /// @return tokenId The token's Id. 
    function mintNFT() public returns (uint256 tokenId) {
        unchecked {
            s_tokenCounter++;
        }
        tokenId = s_tokenCounter;
        s_tokenIdToMood[tokenId] = Mood.HAPPY;
        _safeMint(msg.sender, tokenId);

        return tokenId;
    }

    /// @notice Allows token owners flip token mood based on their current mood.
    /// @param tokenId The token's Id.
    function flipMood(uint256 tokenId) public {
        // Revert if caller is not the approved or the token owner.
        if (getApproved(tokenId) != msg.sender && _ownerOf(tokenId) != msg.sender) {
            revert MoodNFT__OnlyNFTOwnerAndApprovedCanFlipMood(tokenId);
        }

        // Read the token's current mood.
        Mood currentMood = s_tokenIdToMood[tokenId];

        // Set the token's current mood to sad if happy, and happy if sad.
        if (currentMood == Mood.HAPPY) {
            s_tokenIdToMood[tokenId] = Mood.SAD;
        } else {
            s_tokenIdToMood[tokenId] = Mood.HAPPY;
        }
    }

    // ======================================== Public Read Functions ====================================
    /// @notice Returns the token's uniform resource identifier.
    /// @param tokenId The token id.
    /// @return concantenated baseUrl and the encoded base64 imageURI. 
    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        string memory imageURI;

        if (s_tokenIdToMood[tokenId] == Mood.HAPPY) {
            imageURI = s_happySvgImageURI;
        } else {
            imageURI = s_sadSvgImageURI;
        }

        return string
            // Concantenate the baseURI and the encoded base64.
            .concat(
            _baseURI(),
            // Encode to base64 using openzeppelin Base64.
            Base64.encode(
                // Return the bytes of the following strings.
                bytes(
                    abi.encodePacked(
                        '{"name": "',
                        name(),
                        '", "description": "An NFT that reflects the owners mood.", "attributes": [{"trait_type": "moodiness", "value": 100}], "image": "',
                        imageURI,
                        '"}'
                    )
                )
            )
        );
    }

    /// @notice Returns the token's mood. 
    /// @param tokenId The token's id. 
    function tokenMood(uint256 tokenId) public view returns (Mood) {
        return s_tokenIdToMood[tokenId];
    }
}
