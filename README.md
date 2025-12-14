# Tormentor DEX

**Tormentor DEX** is an Automated Market Maker (AMM) decentralized exchange built on the IOTA blockchain using Move smart contracts. It implements a Uniswap V2-style constant product market maker with integrated fee distribution mechanisms.

## Features

- **Swap Functionality**: Trade between any two tokens using the x*y=k constant product formula
- **Liquidity Provision**: Add and remove liquidity to earn trading fees
- **Fee Splitting**: Trading fees are split between liquidity providers (80%) and protocol (20%)
- **Sandbox Registry**: Token registry for easy discovery of trading pairs
- **Position Management**: Track individual liquidity positions via NFTs

## Architecture

### Core Components

1. **Pool Registry (`PoolRegistry`)**: Tracks all active trading pairs and their object IDs
2. **Trading Pool (`Pool<A, B>`)**: Holds reserves for token pair A/B with fee accounting
3. **Liquidity Position (`Position<A, B>`)**: Represents LP's share via NFT ownership

### Fee Structure

- **Swap Fee**: 0.30% of each trade
- **Fee Distribution**:
  - 80% to Liquidity Providers (LPs)
  - 20% to Protocol (Protocol Fee Recipient)

### Contract Functions

#### Pool Management
- `create_pool<A, B>()`: Initialize a new trading pair
- `create_registry()`: Create registry for tracking pools

#### Liquidity Operations
- `add_liquidity<A, B>()`: Deposit tokens to receive LP shares
- `remove_liquidity_partial<A, B>()`: Withdraw proportional liquidity and earned fees

#### Trading Operations
- `swap_a_to_b<A, B>()`: Trade token A for token B
- `swap_b_to_a<A, B>()`: Trade token B for token A

#### Fee Management
- `claim_protocol_fees<A, B>()`: Withdraw accumulated protocol fees (only owner)

## Supported Tokens

The project includes mock implementations for demonstration purposes:

- **MOCK_IDR**: Mock Indonesian Rupiah token
- **MOCK_USDC**: Mock USD Coin token
- **token_wrapper.move**: Utility functions for minting/burning tokens

## Key Constants

- `BPS_DENOM`: 10,000 basis points denominator
- `SWAP_FEE_BPS`: 30 (0.30% total fee)
- `PROTOCOL_FEE_SHARE_BPS`: 2,000 (20% of fee to protocol)

## Design Notes

- Uses Uniswap V2 style liquidity provision with sqrt(price) pricing
- Implements a registry system to prevent creation of duplicate pools
- LPs earn fees from both their proportional share of reserves and accumulated fees
- Protocol fees are held separately and only accessible to the pool creator

## Development Status

This is a sandbox implementation for demonstration and testing purposes. While the core AMM logic is implemented, additional security measures and optimizations may be required for production deployment.

## Setup

To build the project:

```bash
# Build the Move package
move build

# Run tests
move test
```

## Deployment Notes

1. Deploy the registry contract first and note the object ID for your frontend
2. Each pool creates a unique object ID that should be registered in the registry
3. Frontend integration requires tracking both registry ID and individual pool IDs

## Security Considerations

- The fee recipient is set to the pool creator at initialization
- Minimum slippage protection via `min_out` parameters
- Duplicate pool prevention for same token pairs

---

*This project is in development phase and should be used for testing purposes only.*