// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

import { TokenContract } from "./TokenContract.sol";
import { Events } from "./lib/events.sol";

contract SavingsContract {
    TokenContract public token;

    mapping(address => uint256) public savingsBalances;

    constructor(address _tokenAddress) {
        token = TokenContract(_tokenAddress); 
    }

    function deposit(uint256 amount) external {
        require(amount > 0, "amount must be > 0");

        token.transferFrom(msg.sender, address(this), amount);

        savingsBalances[msg.sender] += amount;

        emit Events.Deposit(msg.sender, amount);
    }

    function withdraw(uint256 amount) external {
        require(amount > 0, "amount must be > 0");
        require(savingsBalances[msg.sender] >= amount, "insufficient savings");

        savingsBalances[msg.sender] -= amount;

        token.transfer(msg.sender, amount);

        emit Events.Withdraw(msg.sender, amount);
    }

    function balance() external view returns (uint256) {
        return savingsBalances[msg.sender];
    }
}
