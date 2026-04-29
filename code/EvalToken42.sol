// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract EvalToken42 is ERC20 {
    address public admin;

    constructor() ERC20("EvalToken42", "ET42") {
        admin = msg.sender;
    }

    // Override decimals to return 0 (whole numbers only)
    function decimals() public pure override returns (uint8) {
        return 0;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    // Mint 100 tokens as 100 (no decimals)
    function mint(address to, uint256 amount) public onlyAdmin {
        _mint(to, amount);
    }

    function requestEvaluation() public {
        require(balanceOf(msg.sender) >= 1, "Not enough tokens");
        _burn(msg.sender, 1);
    }

    function completeEvaluation() public {
        _mint(msg.sender, 1);
    }
}