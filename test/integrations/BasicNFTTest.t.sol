// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {DeployBasicNFT} from "script/DeployBasicNFT.s.sol";
import {BasicNFT} from "src/BasicNFT.sol";
import {MintBasicNFT} from "script/Interactions.s.sol";

contract BasicNFTTest is Test {
    DeployBasicNFT public deployer;
    BasicNFT public basicNFT;
    MintBasicNFT public mintBasicNFT;

    address public USER = makeAddr("USER");
    string public constant PUG_URL = "ipfs://QmTwA6MM5W3tVY4GAqf9KofhxtWkCLtqfopfP8vmrFDDqp/?filename=0-PUG.json";

    function setUp() public {
        deployer = new DeployBasicNFT();
        basicNFT = deployer.run();

        mintBasicNFT = new MintBasicNFT();
    }

    function testConstructor_InitializesTokenNameAndSymbol() public view {
        string memory expectedName = "Dogie";
        string memory actualName = basicNFT.name();

        string memory expectedSymbol = "DOG";
        string memory actualSymbol = basicNFT.symbol();

        assertEq(keccak256(abi.encodePacked(expectedName)), keccak256(abi.encodePacked(actualName)));
        assertEq(keccak256(abi.encodePacked(expectedSymbol)), keccak256(abi.encodePacked(actualSymbol)));
    }

    function testMintNFT_Succeeds() public {
        vm.prank(USER);
        basicNFT.mintNFT(PUG_URL);

        string memory actualURI = basicNFT.tokenURI(1);

        assertEq(basicNFT.balanceOf(USER), 1);
        assertEq(keccak256(abi.encodePacked(PUG_URL)), keccak256(abi.encodePacked(actualURI)));
    }

    function testMintBasicNFTOnInteraction_Succeeds() public {
        mintBasicNFT.mintNFTOnContract(address(basicNFT));
    }
}
