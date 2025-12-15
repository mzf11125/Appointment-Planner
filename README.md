# Appointment Planner

## Description

Appointment Planner on-chain dApp for secure, transparent tracking on IOTA.

**Smart Contract**: [View on IOTA Explorer](https://explorer.iota.org/object/0xab251683699e57356414963f6b27541a13d179dc81ae67430156938d9a8647c9?network=devnet)

---

## Screenshot

![Contract Explorer Screenshot](image/screenshot/explorer.png)

---

## Explorer Link & Contract Address

- **Network**: Devnet
- **Package ID**: `0xab251683699e57356414963f6b27541a13d179dc81ae67430156938d9a8647c9`
- **Explorer**: [View on IOTA Explorer](https://explorer.iota.org/object/0xab251683699e57356414963f6b27541a13d179dc81ae67430156938d9a8647c9?network=devnet)

---

## 🚀 Quick Start

```bash
# Install dependencies
npm install --legacy-peer-deps

# Deploy the smart contract
npm run iota-deploy

# Start development server
npm run dev
```

## 💡 How It Works

1. **Create Your Appointment Planner**: Deploy the smart contract to create your personal appointmentplanner on the IOTA blockchain
2. **Add Items**: Use the `add_appointment()` function to add new items on-chain
3. **Manage Items**: Remove items using `remove_appointment()` when needed
4. **Track Your Collection**: Query `get_appointment_count()` to see how many items you've saved

The contract uses IOTA's shared object model, ensuring your data is:
- **Private**: Only you can access and modify your items
- **Secure**: Blockchain-level encryption and security
- **Permanent**: Items are stored immutably on the blockchain
- **Accessible**: Access from anywhere with your wallet

## ✨ Features

- 🔐 **Decentralized Storage**: Data stored on IOTA blockchain
- 👤 **Privacy First**: Complete control over your data
- 🔒 **Secure**: Military-grade blockchain security
- 📊 **Trackable**: Monitor your collection size
- 🌐 **Cross-Platform**: Access from any device
- ⚡ **Fast**: Instant access to your data
- 💰 **Low Cost**: Minimal transaction fees
- 🔍 **Transparent**: All operations are verifiable

## 🛠️ Technical Stack

- **Frontend**: Next.js 16, React 19, TypeScript
- **Blockchain**: IOTA Testnet
- **Smart Contracts**: Move Language
- **UI Components**: Radix UI
- **Wallet Integration**: IOTA dApp Kit
