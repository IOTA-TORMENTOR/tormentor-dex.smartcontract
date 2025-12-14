// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

module tormentor_dex::mock_idr;

use iota::coin::{Self, TreasuryCap};
use iota::url;

// The type identifier of coin. The coin will have a type
// tag of kind: `Coin<package_object::mycoin::MYCOIN>`
// Make sure that the name of the type matches the module's name.
public struct MOCK_IDR has drop {}

// Module initializer is called once on module publish. A treasury
// cap is sent to the publisher, who then controls minting and burning.
fun init(witness: MOCK_IDR, ctx: &mut TxContext) {
    let (treasury, metadata) = coin::create_currency(
        witness,
        6,
        b"IDR Coin",
        b"IDR",
        b"this is mock IDR",
        option::some(
            url::new_unsafe_from_bytes(b"https://cdn-icons-png.flaticon.com/512/2413/2413088.png"),
        ),
        ctx,
    );
    // Freezing this object makes the metadata immutable, including the title, name, and icon image.
    // If you want to allow mutability, share it with public_share_object instead.
    transfer::public_freeze_object(metadata);
    transfer::public_transfer(treasury, ctx.sender())
}

// Create MOCK_IDRs using the TreasuryCap.
public fun mint(
    treasury_cap: &mut TreasuryCap<MOCK_IDR>,
    amount: u64,
    recipient: address,
    ctx: &mut TxContext,
) {
    let coin = coin::mint(treasury_cap, amount, ctx);
    transfer::public_transfer(coin, recipient)
}

public fun burn(treasury: &mut coin::TreasuryCap<MOCK_IDR>, coins: coin::Coin<MOCK_IDR>) {
    coin::burn(treasury, coins);
}
