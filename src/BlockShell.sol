//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract BlockShell is ERC721 {
    uint256 private s_tokenCounter;

    mapping(uint256 => string) private s_tokenIdToTokenURI;

    constructor() ERC721("BlockShell", "BSH") {
        s_tokenCounter = 0;
    }

    function mintNFT(string memory tokenUri) public {
        _safeMint(msg.sender, s_tokenCounter);

        s_tokenIdToTokenURI[s_tokenCounter] = tokenUri;

        s_tokenCounter++;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        return s_tokenIdToTokenURI[tokenId];
    }
}
