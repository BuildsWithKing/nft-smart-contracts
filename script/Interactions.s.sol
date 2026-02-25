// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {BasicNFT} from "src/BasicNFT.sol";
import {MoodNFT} from "src/MoodNFT.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";

contract MintBasicNFT is Script {
    string public constant PUG_URL = "ipfs://QmTwA6MM5W3tVY4GAqf9KofhxtWkCLtqfopfP8vmrFDDqp/?filename=0-PUG.json";

    function run() external {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment("BasicNFT", block.chainid);
        mintNFTOnContract(mostRecentlyDeployed);
    }

    function mintNFTOnContract(address contractAddress) public {
        vm.startBroadcast();
        BasicNFT(contractAddress).mintNFT(PUG_URL);
        vm.stopBroadcast();
    }
}

contract MintMoodNFT is Script {
    function run() external {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment("MoodNFT", block.chainid);
        uint256 tokenId = mintNFTOnContract(mostRecentlyDeployed);
        flipMood(mostRecentlyDeployed, tokenId);
    }

    function mintNFTOnContract(address contractAddress) public returns (uint256) {
        vm.startBroadcast();
        uint256 tokenId = MoodNFT(contractAddress).mintNFT();
        vm.stopBroadcast();
        return tokenId;
    }

    function flipMood(address contractAddress, uint256 tokenId) public {
        vm.startBroadcast();
        MoodNFT(contractAddress).flipMood(tokenId);
        vm.stopBroadcast();
    }
}
