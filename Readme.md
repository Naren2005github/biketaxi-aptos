![alt text](image.png)

# Bike Taxi Worker Registry - Aptos Move Smart Contract

A simple and efficient smart contract for managing bike taxi worker data and safety on the Aptos blockchain.

## Overview

This contract provides a decentralized registry system for bike taxi workers, enabling transparent tracking of worker credentials, safety scores, and emergency contacts.

## Features

- **Worker Registration**: Secure on-chain registration with license verification
- **Safety Tracking**: Real-time safety score monitoring (0-100 scale)
- **Emergency Contacts**: Store emergency contact addresses for worker safety
- **Ride Tracking**: Automatic counting of completed rides
- **Active Status**: Track worker availability

## Contract Structure

### WorkerProfile
```move
struct WorkerProfile {
    worker_address: address,     // Unique worker identifier
    license_id: String,          // License/ID number
    is_active: bool,             // Working status
    safety_score: u64,           // Safety rating (0-100)
    total_rides: u64,            // Completed rides
    emergency_contact: address,  // Emergency contact
}
```

## Functions

### 1. `register_worker`
Register a new bike taxi worker.

**Parameters:**
- `worker: &signer` - The worker's signer
- `license_id: String` - Worker's license/ID number
- `emergency_contact: address` - Emergency contact address

**Initial Values:**
- Safety score: 100 (perfect score)
- Total rides: 0
- Active status: true

### 2. `update_safety_status`
Update worker's safety metrics after rides.

**Parameters:**
- `worker_addr: address` - Worker's address
- `new_safety_score: u64` - Updated safety score (0-100)
- `rides_completed: u64` - Number of new completed rides

## Error Codes

- `E_ALREADY_REGISTERED (1)`: Worker already registered
- `E_NOT_REGISTERED (2)`: Worker not found in registry
- `E_INVALID_SAFETY_SCORE (3)`: Safety score outside 0-100 range

## Usage Example

```move
// Register a new worker
register_worker(
    &worker_signer,
    b"LICENSE123456",
    @emergency_contact_address
);

// Update safety status after rides
update_safety_status(
    @worker_address,
    95,  // New safety score
    5    // Rides completed
);
```

## Deployment

1. Compile the contract:
```bash
aptos move compile
```

2. Deploy to Aptos:
```bash
aptos move publish
```

## Safety Features

- **Immutable Registration**: Once registered, core worker data is secured
- **Score Validation**: Safety scores are validated to stay within 0-100 range
- **Emergency Contacts**: Quick access to emergency contacts when needed
- **Transparent History**: All rides and safety updates tracked on-chain

## Future Enhancements

- Multi-signature emergency protocols
- Reputation-based incentives
- Integration with ride-hailing platforms
- Real-time incident reporting
- Insurance claim automation

## License

MIT License - Feel free to use and modify for your bike taxi platform!

---

Built with ❤️ for bike taxi worker safety on Aptos