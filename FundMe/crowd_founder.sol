// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {PriceConverter} from "./price_feed.sol";

/**
 * @title CrowdFund
 * @notice A simple crowdfunding contract where people send ETH
 *         and we check if they sent at least $5 worth.
 */
contract CrowdFund {

    using PriceConverter for uint256;

    // Minimum donation in USD (with 18 decimal places)
    // This means $5.00 minimum
    uint256 public constant MINIMUM_USD = 5 * 1e18;

    address public immutable owner;

    // List of everyone who sent money
    address[] public funders;

    // Tracks how much each person sent (in Wei)
    mapping(address => uint256) public amountFunded;

    // ── Events ──────────────────────────────────────────────────────────────
    event Funded(address indexed funder, uint256 ethAmount, uint256 usdValue);
    event Withdrawn(uint256 amount);

    // ── Errors ──────────────────────────────────────────────────────────────
    error CrowdFund__NotEnoughUSD();
    error CrowdFund__NotOwner();
    error CrowdFund__WithdrawFailed();

    // ── Modifiers ───────────────────────────────────────────────────────────
    modifier onlyOwner() {
        if (msg.sender != owner) revert CrowdFund__NotOwner();//coustom error will save uch gas than revert + require option
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // ── Main Functions ──────────────────────────────────────────────────────

    /**
     * @notice Send ETH to fund this campaign.
     *         The ETH you send must be worth at least $5 USD.
     */
    function fund() public payable {
        // Convert the ETH sent to its USD value using Chainlink
        uint256 usdValue = msg.value.ethToUsd();

        // Reject if not enough USD value
        if (usdValue < MINIMUM_USD) revert CrowdFund__NotEnoughUSD();

        // Record the funder if first time
        if (amountFunded[msg.sender] == 0) {
            funders.push(msg.sender);
        }

        amountFunded[msg.sender] += msg.value;

        emit Funded(msg.sender, msg.value, usdValue);
    }

    /**
     * @notice Owner can withdraw all collected funds.
     */
    function withdraw() public onlyOwner {
        uint256 balance = address(this).balance;

        // Reset all funder balances
        for (uint256 i = 0; i < funders.length; i++) {
            amountFunded[funders[i]] = 0;
        }
        delete funders;

        // Send all ETH to the owner
        (bool success, ) = payable(owner).call{value: balance}("");
        if (!success) revert CrowdFund__WithdrawFailed();

        emit Withdrawn(balance);
    }

    /**
     * @notice Check the current ETH price in USD (for UI use)
     * @return Current ETH price in USD with 18 decimal places
     */
    function getEthPrice() public view returns (uint256) {
        return PriceConverter.getEthUsdPrice();
    }

    /**
     * @notice Returns total ETH balance of this contract
     */
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Allow direct ETH sends
    receive() external payable { fund(); }
    fallback() external payable { fund(); }
}


// ---

// ## How it works — simple summary
// ```
// User sends ETH
//       ↓
// fund() is called
//       ↓
// Chainlink price feed is asked: "What is 1 ETH worth in USD right now?"
//       ↓
// We multiply: ETH sent × ETH price = USD value
//       ↓
// If USD value < $5  →  Transaction rejected
// If USD value ≥ $5  →  Donation accepted 