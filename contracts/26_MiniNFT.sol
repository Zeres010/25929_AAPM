// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

//ALEXANDER PRIETO

contract MiniNFT is ERC721, Ownable {
    uint256 private _nextTokenId;

    constructor() 
        ERC721("Mi Galeria de arte", "GAL") Ownable(msg.sender) {
    }

    function crearCuadro(address _propietario) external onlyOwner {
        _safeMint(_propietario, ++_nextTokenId);
    }
    /*
    function crearCuadro(address _propietario, uint256 _idCuadro) external onlyOwner {
        _safeMint(_propietario, _idCuadro);
    }
    */
}