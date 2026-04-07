// SPDX-License-Identifier: MIT
// Originally based on Chainlink's AutomationRegistry2_1
// https://github.com/smartcontractkit/chainlink/blob/contracts-v1.3.0/contracts/src/v0.8/automation/v2_1/
pragma solidity ^0.8.0;

interface IAutomationRegistry {
    /**
     * @notice Get the forwarder contract assigned to an upkeep
     * @param id The upkeep ID
     * @return The forwarder address
     */
    function getForwarder(uint256 id) external view returns (address);

    /**
     * @notice Cancel an upkeep. Funds can be withdrawn after a delay.
     * @param id The upkeep ID to cancel
     */
    function cancelUpkeep(uint256 id) external;

    /**
     * @notice Withdraw remaining LINK from a cancelled upkeep
     * @param id The upkeep ID to withdraw from
     * @param to The address to send LINK to
     */
    function withdrawFunds(uint256 id, address to) external;

    /**
     * @notice Add LINK funds to an upkeep
     * @param id The upkeep ID to fund
     * @param amount The amount of LINK to add (in juels)
     */
    function addFunds(uint256 id, uint96 amount) external;

    /**
     * @notice Get the LINK balance of an upkeep
     * @param id The upkeep ID
     * @return balance The current LINK balance
     */
    function getBalance(uint256 id) external view returns (uint96 balance);
}
