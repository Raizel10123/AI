# Secure Luau Foundations

Roblox clients can send arbitrary RemoteEvent requests. The server must authorize every action affecting combat, currency, inventory, progress, or rewards.

## Validation rules

1. Treat remote arguments as untrusted input.
2. Validate type, length, finite numeric values, bounds, and allowed IDs.
3. Check ownership using server-side player data.
4. Verify gameplay state and proximity server-side.
5. Rate-limit repeated and expensive actions.
6. Derive prices, damage, and rewards on the server.
7. Keep API keys and secrets outside replicated scripts and public repositories.

## Example contract

Client says: `RequestEquip(unitId)`.

Server checks: `unitId` is a permitted string; player owns that unit; the unit is eligible; the requested slot exists; and the user has not exceeded action limits. Only then does the server update authoritative loadout state.

Do **not** design `RequestEquip(unitId, coinsToGrant, power)` and trust the client-provided reward values.

## Adversarial testing

Send wrong types, huge strings, NaN, infinite numbers, forged inventory IDs, repeated requests, requests during transitions, and requests from invalid locations. A secure server should reject them without breaking legitimate gameplay.

Write down who can call a remote, what it accepts, who authorizes it, and which persistent data it changes. Audit this contract every time the feature grows.
