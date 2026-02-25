// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {MoodNFT} from "src/MoodNFT.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract DeployMoodNFT is Script {
    string public HAPPY_SVG = vm.readFile("image/happy.svg");
    string public SAD_SVG = vm.readFile("image/sad.svg");

    function run() external returns (MoodNFT) {
        vm.startBroadcast();
        MoodNFT moodNFT = new MoodNFT(svgToImageURI(SAD_SVG), svgToImageURI(HAPPY_SVG));
        vm.stopBroadcast();
        return moodNFT;
    }

    /// @notice This converts svg to image URI.
    /// @param svg The svg code.
    function svgToImageURI(string memory svg) public pure returns (string memory) {
        string memory baseURL = "data:image/svg+xml;base64,";
        string memory svgBase64Encoded = Base64.encode(bytes(string(abi.encodePacked(svg))));

        return string.concat(baseURL, svgBase64Encoded);
    }
}
