// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

module tormentor_dex::token_wrapper;

use iota::coin::{Self, TreasuryCap, split as coin_split};
use iota::tx_context::sender as tx_sender;
use tormentor_dex::mock_idr;
use tormentor_dex::mock_usdc;

/// Wrapper entry untuk mint hanya MOCK_IDR
public entry fun mint_idr_only(
    treasury_cap_idr: &mut TreasuryCap<mock_idr::MOCK_IDR>, // Full type path
    amount: u64, // Amount dalam subunits (decimals=6)
    recipient: address, // Primitive address
    ctx: &mut TxContext,
) {
    mock_idr::mint(treasury_cap_idr, amount, recipient, ctx); // Panggil langsung, no assign
}

/// Wrapper entry untuk mint hanya MOCK_USDC
public entry fun mint_usdc_only(
    treasury_cap_usdc: &mut TreasuryCap<mock_usdc::MOCK_USDC>, // Full type path
    amount: u64, // Amount dalam subunits (decimals=6)
    recipient: address, // Primitive address
    ctx: &mut TxContext,
) {
    mock_usdc::mint(treasury_cap_usdc, amount, recipient, ctx); // Panggil langsung
}

/// Wrapper entry untuk mint kedua token sekaligus (amount bisa beda)
public entry fun mint_both(
    treasury_cap_idr: &mut TreasuryCap<mock_idr::MOCK_IDR>, // Full type IDR
    amount_idr: u64, // Amount IDR
    treasury_cap_usdc: &mut TreasuryCap<mock_usdc::MOCK_USDC>, // Full type USDC
    amount_usdc: u64, // Amount USDC
    recipient: address, // Recipient sama
    ctx: &mut TxContext,
) {
    // Mint IDR (transfer otomatis di internal mint)
    mock_idr::mint(treasury_cap_idr, amount_idr, recipient, ctx);

    // Mint USDC (transfer otomatis)
    mock_usdc::mint(treasury_cap_usdc, amount_usdc, recipient, ctx);
}

public entry fun burn_idr_only(
    treasury_cap_idr: &mut TreasuryCap<mock_idr::MOCK_IDR>,
    mut coins: coin::Coin<mock_idr::MOCK_IDR>,
    amount: u64,
    ctx: &mut TxContext,
) {
    let sender = tx_sender(ctx);

    // Split amount to burn
    let burn_coin = coin_split(&mut coins, amount, ctx);
    mock_idr::burn(treasury_cap_idr, burn_coin);

    // SISA coin WAJIB dikonsumsi → balikin ke sender
    transfer::public_transfer(coins, sender);
}

public entry fun burn_usdc_only(
    treasury_cap_idr: &mut TreasuryCap<mock_usdc::MOCK_USDC>,
    mut coins: coin::Coin<mock_usdc::MOCK_USDC>,
    amount: u64,
    ctx: &mut TxContext,
) {
    let sender = tx_sender(ctx);

    // Split amount to burn
    let burn_coin = coin_split(&mut coins, amount, ctx);
    mock_usdc::burn(treasury_cap_idr, burn_coin);

    // SISA coin WAJIB dikonsumsi → balikin ke sender
    transfer::public_transfer(coins, sender);
}
