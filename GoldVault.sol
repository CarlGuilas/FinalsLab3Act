// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// OpenZeppelin Imports
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol";

/*
    MockGold Token (Underlying ERC20 Asset)
*/
contract MockGold is ERC20 {

    constructor() ERC20("Mock Gold", "GLD") {
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }
}


/*
    SimpleGoldVault (ERC-4626 Tokenized Vault)
*/
contract SimpleGoldVault is ERC4626 {

    constructor(address _asset)
        ERC20("Vault Gold", "vGLD")
        ERC4626(IERC20(_asset))
    {}

}
