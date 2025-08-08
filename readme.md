
# 💰 BasicWallet Smart Contract

A simple Ethereum-compatible wallet contract deployed and verified on **Base Sepolia Testnet**.  
It allows the contract owner to securely store, withdraw, and track ETH transactions on-chain.

---

## 🔗 Deployed Contract

- **Address:** [`0x5d7115eE25a4e7aFDBD4AeA0076DcfD5De9249A5`](https://sepolia.basescan.org/address/0x5d7115eE25a4e7aFDBD4AeA0076DcfD5De9249A5)
- **Network:** Base Sepolia Testnet
- **Status:** ✅ Verified on BaseScan
- **License:** MIT

---

## 📜 Features

- **Deposit ETH** with a custom description
- **Withdraw ETH** (only contract owner)
- Track **transaction history** with details:
  - Recipient
  - Amount
  - Timestamp
  - Description
  - Direction (incoming/outgoing)
- Retrieve wallet balance
- Retrieve specific transactions by index

---

## 🛠️ Functions Overview

| Function | Description |
|----------|-------------|
| `deposit(string)` | Deposit ETH into the wallet with an optional description |
| `withdraw(address payable, uint256, string)` | Withdraw ETH to a specified address (only owner) |
| `getBalance()` | View wallet’s ETH balance |
| `getTransactionCount()` | View total number of transactions recorded |
| `getTransaction(uint256)` | Get details of a specific transaction |

---

## 🧪 Example Interaction

```solidity
// Deposit ETH into the wallet
basicWallet.deposit{value: 1 ether}("Initial funding");

// Withdraw ETH (only owner can call)
basicWallet.withdraw(payable(0xRecipientAddress), 0.5 ether, "Payment to vendor");

// Check balance
uint256 balance = basicWallet.getBalance();

// Get transaction details
(address to, uint amount, uint time, string memory desc, bool incoming) = basicWallet.getTransaction(0);
````

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).

```

