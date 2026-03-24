# iautomation

A minimal Chainlink-compatible automation interface for the Uniteum ecosystem.

## Why

Chainlink's `AutomationCompatibleInterface` is the standard interface for on-chain automation, but importing it pulls in the entire Chainlink contracts dependency. This repo provides the same interface standalone, so Uniteum contracts can remain compatible with Chainlink Automation without the dependency overhead.

## Usage

The interface exposes two functions:

- `checkUpkeep(bytes calldata checkData)` — called off-chain to determine if work needs to be performed. Restricted to `view` for safety, unlike Chainlink's original, to prevent unintended state changes during simulation.
- `performUpkeep(bytes calldata performData)` — called on-chain by keepers when upkeep is needed.

## License

MIT — originally based on [Chainlink's AutomationCompatibleInterface](https://github.com/smartcontractkit/chainlink/blob/develop/contracts/src/v0.8/automation/interfaces/AutomationCompatibleInterface.sol).
