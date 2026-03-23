// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// This is the standard Chainlink interface
// It tells our contract how to talk to Chainlink's price feed
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

library PriceConverter {

    /**
     * @notice Returns the current price of 1 ETH in USD
     * @dev Price is returned with 18 decimal places
     * @return price  e.g. 3000_000000000000000000 means $3000.00
     */
    function getEthUsdPrice() internal  view returns (uint256) {
        // This is the Chainlink ETH/USD price feed address on Sepolia testnet
        // For Mainnet use: 0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419
        AggregatorV3Interface priceFeed = AggregatorV3Interface(
            0x694AA1769357215DE4FAC081bf1f309aDC325306 // Sepolia ETH/USD
        );

        // latestRoundData() returns several values, we only need 'answer'
        (, int256 answer, , , ) = priceFeed.latestRoundData();

        // Chainlink returns price with 8 decimals (e.g., 300000000000 = $3000.00)
        // We convert it to 18 decimals to match ETH's decimal format
        return uint256(answer * 1e10);
    }

    /**
     * @notice Converts an ETH amount to its USD value
     * @param ethAmountInWei  The amount of ETH in Wei (1 ETH = 1e18 Wei)
     * @return USD value with 18 decimal places
     */
    function ethToUsd(uint256 ethAmountInWei) internal view returns (uint256) {
        uint256 ethPriceInUsd = getEthUsdPrice();
        // Both values have 18 decimals, so we divide by 1e18 to normalize
        return (ethAmountInWei * ethPriceInUsd) / 1e18;
    }
}