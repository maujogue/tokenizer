// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

// @title EvalToken42
// @notice ERC-20 token for a 42-style evaluation metaphor: whole-unit balances only, admin-controlled supply.
// @dev Inherits OpenZeppelin ERC20; decimals are 0 so `amount` is always whole tokens.
contract EvalToken42 is ERC20 {
    // @notice Deployer becomes the only address allowed to mint new supply.
    address public admin;

    // @dev Name/symbol are fixed; `admin` is set once to `msg.sender`.
    constructor() ERC20("EvalToken42", "ET42") {
        admin = msg.sender;
    }

    // @notice ERC-20 units are integers (no fractional tokens in wallet UIs).
    function decimals() public pure override returns (uint8) {
        return 0;
    }

    // @dev Reverts unless the caller is `admin`.
    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    // @notice Creates `amount` new tokens and credits `to` (only callable by `admin`).
    // @param to Recipient address.
    // @param amount Whole-token amount (`decimals()` is 0).
    function mint(address to, uint256 amount) public onlyAdmin {
        _mint(to, amount);
    }

    // @notice Batch mint: credits each address in `to` with the corresponding entry in `amounts` (only callable by `admin`).
    // @param to Array of recipient addresses.
    // @param amounts Array of whole token amounts to mint for each recipient (must match `decimals() == 0`).
    function batchMint(address[] memory to, uint256[] memory amounts) public onlyAdmin {
        require(to.length == amounts.length, "Length mismatch");
        for (uint256 i = 0; i < to.length; i++) {
            _mint(to[i], amounts[i]);
        }
    }

    // @notice Moves exactly 1 ET42 token from caller to `to` using the ERC20 `transfer` method.
    // @param to Recipient address. Cannot be the caller.
    // @dev Will revert if sender does not have at least 1 token, if transfer fails, or if `to` is sender.
    function sendEvalPoint(address to) public returns (bool) {
        require(to != msg.sender, "Cannot send to yourself");
        return transfer(to, 1);
    }
}
