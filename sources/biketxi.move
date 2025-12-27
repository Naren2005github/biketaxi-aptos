module Mymodule::BikeTaxiWorkerRegistry {
    use aptos_framework::signer;
    use std::string::String;

    /// Struct representing a bike taxi worker's profile
    struct WorkerProfile has store, key {
        worker_address: address,     // Worker's unique address
        license_id: String,          // License/ID number
        is_active: bool,             // Current working status
        safety_score: u64,           // Safety rating (0-100)
        total_rides: u64,            // Total completed rides
        emergency_contact: address,  // Emergency contact address
    }

    /// Error codes
    const E_ALREADY_REGISTERED: u64 = 1;
    const E_NOT_REGISTERED: u64 = 2;
    const E_INVALID_SAFETY_SCORE: u64 = 3;

    /// Function to register a new bike taxi worker with their details
    public fun register_worker(
        worker: &signer,
        license_id: String,
        emergency_contact: address
    ) {
        let worker_addr = signer::address_of(worker);
        
        // Ensure worker is not already registered
        assert!(!exists<WorkerProfile>(worker_addr), E_ALREADY_REGISTERED);

        let profile = WorkerProfile {
            worker_address: worker_addr,
            license_id,
            is_active: true,
            safety_score: 100,  // Start with perfect score
            total_rides: 0,
            emergency_contact,
        };
        
        move_to(worker, profile);
    }

    /// Function to update worker's safety status after each ride
    public fun update_safety_status(
        worker_addr: address,
        new_safety_score: u64,
        rides_completed: u64
    ) acquires WorkerProfile {
        // Validate safety score is within range
        assert!(new_safety_score <= 100, E_INVALID_SAFETY_SCORE);
        assert!(exists<WorkerProfile>(worker_addr), E_NOT_REGISTERED);

        let profile = borrow_global_mut<WorkerProfile>(worker_addr);
        profile.safety_score = new_safety_score;
        profile.total_rides = profile.total_rides + rides_completed;
    }
}