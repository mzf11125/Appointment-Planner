// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Appointment Planner Contract
/// A shared object for managing appointmentplanner.
/// Rules:
/// - anyone can create and share a appointmentplanner
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module appointmentplanner::contract {
  /// A shared appointmentplanner object.
  public struct Appointmentplanner has key {
    id: UID,
    owner: address,
    appointment_count: u64
  }

  /// Create and share a Appointmentplanner object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Appointmentplanner {
      id: object::new(ctx),
      owner: ctx.sender(),
      appointment_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_appointment(manager: &mut Appointmentplanner, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.appointment_count = manager.appointment_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_appointment(manager: &mut Appointmentplanner, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.appointment_count > 0, 1);
    manager.appointment_count = manager.appointment_count - 1;
  }

  /// Get count
  public fun get_appointment_count(manager: &Appointmentplanner): u64 {
    manager.appointment_count
  }
}
