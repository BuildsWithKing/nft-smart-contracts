// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test, console} from "forge-std/Test.sol";
import {DeployMoodNFT} from "script/DeployMoodNFT.s.sol";
import {MoodNFT} from "src/MoodNFT.sol";

contract DeployMoodNFTTest is Test {
    DeployMoodNFT public deployer;
    MoodNFT public moodNFT;

    function setUp() public {
        deployer = new DeployMoodNFT();
        moodNFT = deployer.run();
    }

    function testConvertSvgToURI_Succeeds() public view {
        string memory expectedURI =
            "data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI1MDAiIGhlaWdodD0iNTAwIj48dGV4dCB4PSIwIiB5PSIxNSIgZmlsbD0ib3JhbmdlIj5IaSEgWW91ciBicm93c2VyIGRlY29kZWQgdGhpcyE8L3RleHQ+PC9zdmc+";
        string memory svg =
            '<svg xmlns="http://www.w3.org/2000/svg" width="500" height="500"><text x="0" y="15" fill="orange">Hi! Your browser decoded this!</text></svg>';
        string memory actualURI = deployer.svgToImageURI(svg);

        console.log(actualURI);
        console.log(expectedURI);
        assertEq(keccak256(abi.encodePacked(actualURI)), keccak256(abi.encodePacked(expectedURI)));
    }
}
