// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract BasicWallet {
    address public owner;
    
    struct Transaction {
        address to;
        uint256 amount;
        uint256 timestamp;
        string description;
        bool isIncoming;
    }
    
    Transaction[] public transactions;
    mapping(address => uint256) public balances;
    
    event Deposit(address indexed from, uint256 amount, string description);
    event Withdrawal(address indexed to, uint256 amount, string description);
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }
    
    constructor() {
        owner = msg.sender;
    }
    
    function deposit(string memory description) external payable {
        require(msg.value > 0, "Must send ETH");
        
        balances[address(this)] += msg.value;
        
        transactions.push(Transaction({
            to: address(this),
            amount: msg.value,
            timestamp: block.timestamp,
            description: description,
            isIncoming: true
        }));
        
        emit Deposit(msg.sender, msg.value, description);
    }
    
    function withdraw(address payable to, uint256 amount, string memory description) external onlyOwner {
        require(amount <= address(this).balance, "Insufficient balance");
        require(to != address(0), "Invalid address");
        
        balances[address(this)] -= amount;
        to.transfer(amount);
        
        transactions.push(Transaction({
            to: to,
            amount: amount,
            timestamp: block.timestamp,
            description: description,
            isIncoming: false
        }));
        
        emit Withdrawal(to, amount, description);
    }
    
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
    
    function getTransactionCount() external view returns (uint256) {
        return transactions.length;
    }
    
    function getTransaction(uint256 index) external view returns (
        address to,
        uint256 amount,
        uint256 timestamp,
        string memory description,
        bool isIncoming
    ) {
        require(index < transactions.length, "Transaction does not exist");
        Transaction storage txn = transactions[index];
        return (txn.to, txn.amount, txn.timestamp, txn.description, txn.isIncoming);
    }
}