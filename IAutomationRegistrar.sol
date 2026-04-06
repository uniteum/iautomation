// SPDX-License-Identifier: MIT
// Originally based on Chainlink's AutomationRegistrar2_1
// https://github.com/smartcontractkit/chainlink/blob/contracts-v1.3.0/contracts/src/v0.8/automation/v2_1/AutomationRegistrar2_1.sol
pragma solidity ^0.8.0;

interface IAutomationRegistrar {
    struct RegistrationParams {
        string name;
        bytes encryptedEmail;
        address upkeepContract;
        uint32 gasLimit;
        address adminAddress;
        uint8 triggerType;
        bytes checkData;
        bytes triggerConfig;
        bytes offchainConfig;
        uint96 amount;
    }

    /**
     * @notice The LINK token address used for upkeep funding
     */
    function LINK() external view returns (address);

    /**
     * @notice Register a new upkeep
     * @dev Caller must have approved LINK transfer to this contract
     * @param requestParams The registration parameters
     * @return The upkeep ID
     */
    function registerUpkeep(RegistrationParams calldata requestParams) external returns (uint256);

    /**
     * @notice Get the registrar configuration
     * @return keeperRegistry The address of the automation registry
     * @return minLINKJuels The minimum LINK required for registration
     */
    function getConfig() external view returns (address keeperRegistry, uint256 minLINKJuels);
}
