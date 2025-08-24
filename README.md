# TAKE Token

The utility token of the OVERTAKE platform. Available on BSC (Binance Smart Chain) and Sui blockchain.

## Project Structure

```
.
├── bsc/           # BSC (Binance Smart Chain) smart contracts
│   ├── src/
│   │   ├── TokenImpl.sol    # ERC20 token implementation
│   │   ├── Proxy.sol        # ERC1967 proxy
│   │   └── TransferMode.sol # Transfer mode library
│   └── lib/                 # OpenZeppelin libraries
└── sui/           # Sui blockchain Move module
    └── sources/
        └── take.move        # TAKE token module
```

## BSC Implementation

### Features

- **UUPS Upgradeable**: Upgradeable contract via OpenZeppelin UUPS pattern
- **Role-Based Access Control**:
  - `DEFAULT_ADMIN_ROLE`: Role management and contract upgrades
  - `ADMIN_ROLE`: pause/unpause, transfer controller settings
  - `MINTER_ROLE`: mint/burn permissions
- **Transfer Modes**: Supports 3 transfer modes
  - `NORMAL (0)`: Free transfers
  - `RESTRICTED (1)`: All transfers blocked
  - `CONTROLLED (2)`: Only transfers via transfer controller allowed
- **Pausable**: Pause all token operations in emergency situations

### Build & Test (BSC)

```bash
cd bsc
forge build
forge test
```

### Deployment

```bash
cd bsc
forge script script/Deploy.s.sol --rpc-url <RPC_URL> --broadcast
```

## Sui Implementation

### Features

- **Fixed Supply**: 1,000,000,000 (1 billion) TAKE initial mint
- **Decimals**: 9
- **Immutable**: Treasury cap is frozen, no additional mint/burn possible
- **Metadata**: Token metadata set as immutable

### Build & Test (Sui)

```bash
cd sui
sui move build
sui move test
```

### Deployment

```bash
cd sui
sui client publish --gas-budget 100000000
```

## Deployed Contracts

### Mainnet

| Network | Address |
|---------|---------|
| BSC | [0xE747E54783Ba3F77a8E5251a3cBA19EBe9C0E197](https://bscscan.com/token/0xE747E54783Ba3F77a8E5251a3cBA19EBe9C0E197) |
| Sui | [0x76a49ebaf991fa2d4cb6a352af14425d453fe2ba6802b5ed2361b227150b6689](https://suiscan.xyz/mainnet/object/0x76a49ebaf991fa2d4cb6a352af14425d453fe2ba6802b5ed2361b227150b6689) |

**Sui Token Type:**
```
0x76a49ebaf991fa2d4cb6a352af14425d453fe2ba6802b5ed2361b227150b6689::take::TAKE
```

## Token Specifications

| Property | BSC | Sui |
|----------|-----|-----|
| Symbol | TAKE | TAKE |
| Decimals | 18 | 9 |
| Initial Supply | Configurable | 1,000,000,000 |
| Mintable | Yes (MINTER_ROLE) | No (frozen) |
| Burnable | Yes (MINTER_ROLE) | No (frozen) |
| Upgradeable | Yes (UUPS) | No |

## License

- BSC contracts: MIT License
- Sui module: See LICENSE file
