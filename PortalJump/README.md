# PortalJump - Dimensional Travel System

## Overview

PortalJump is an advanced interdimensional portal management system built on the Stacks blockchain. It enables secure travel between multiple reality gates while maintaining comprehensive logs, energy management, and jumper statistics.

## Core Concept

The contract manages "gates" - portals to different dimensional realities, each with unique physics and stability characteristics. Jumpers use coordinates to traverse dimensions, consuming energy based on distance traveled. The keeper controls gate access and system security.

## Features

### 🌀 Multiple Reality Gates
- Three pre-configured dimensional gates
- Each gate has unique pulse calculations
- Stability and risk level tracking
- Usage statistics per gate

### 🔑 Keeper Management
- Designated keeper controls gate operations
- Authority level system
- Grant/revoke access permissions
- Emergency seal/unseal capabilities

### ⚡ Energy System
- Energy-based jump economy
- Energy reserves per user
- Dynamic energy cost calculation
- Recharge functionality

### 📊 Comprehensive Tracking
- Individual jumper statistics
- Best pulse records
- Total energy consumption
- Jump history with coordinates

### 🛡️ Advanced Security
- Gate stability requirements
- Maximum jump distance limits
- Permission-based gate access
- Emergency system lockdown

## Reality Gates

### 1. Home-Base (ID: 1)
**Description**: Stable normal reality with consistent physical laws

- **Pulse Formula**: a + b (linear addition)
- **Stability**: 100/100 (Perfect)
- **Risk Level**: 0/100 (Safe)
- **Physics**: Standard Earth-like physics
- **Best For**: Beginners, safe travel, low-energy jumps
- **Characteristics**: Predictable outcomes, minimal energy drain

### 2. Flux-Zone (ID: 2)
**Description**: Probability chaos field where outcomes fluctuate wildly

- **Pulse Formula**: a × b² (exponential multiplication)
- **Stability**: 60/100 (Moderate)
- **Risk Level**: 40/100 (Moderate Risk)
- **Physics**: Quantum uncertainty dominates
- **Best For**: Advanced jumpers, high-pulse generation
- **Characteristics**: Unpredictable, high energy yields, dangerous

### 3. Dark-Well (ID: 3)
**Description**: Inverted physics pocket with reversed causality

- **Pulse Formula**: 2a + b/2 (asymmetric formula)
- **Stability**: 30/100 (Low)
- **Risk Level**: 70/100 (High Risk)
- **Physics**: Reversed time flow, inverted matter
- **Best For**: Expert jumpers only, experimental travel
- **Characteristics**: Extreme danger, unique physics, unstable

## Smart Contract Functions

### Read-Only Functions

#### `which-open()`
Returns the currently opened gate ID.
```clarity
(contract-call? .portal-jump which-open)
;; Returns: uint (gate ID)
```

#### `peek-gate(uint)`
Retrieves complete information about a specific gate.
```clarity
(contract-call? .portal-jump peek-gate u1)
;; Returns: (optional { label, vibe, unlocked, found, jumps, stability, risk-level })
```

#### `all-gates()`
Returns a list of all registered gates.
```clarity
(contract-call? .portal-jump all-gates)
;; Returns: (list of gate data)
```

#### `peek-jump(uint)`
Fetches details of a specific jump.
```clarity
(contract-call? .portal-jump peek-jump u1)
;; Returns: (optional { gate-id, jumper, tick, pulse, coord-a, coord-b, energy-used })
```

#### `total-jumps()`
Returns total number of jumps performed.
```clarity
(contract-call? .portal-jump total-jumps)
;; Returns: uint
```

#### `who-keeps()`
Returns the current keeper's principal address.
```clarity
(contract-call? .portal-jump who-keeps)
;; Returns: principal
```

#### `is-sealed()`
Checks if the system is sealed.
```clarity
(contract-call? .portal-jump is-sealed)
;; Returns: bool
```

#### `get-gate-count()`
Returns total number of gates discovered.
```clarity
(contract-call? .portal-jump get-gate-count)
;; Returns: uint
```

#### `get-total-energy()`
Returns total energy consumed by all jumps.
```clarity
(contract-call? .portal-jump get-total-energy)
;; Returns: uint
```

#### `get-keeper-level()`
Returns the keeper's authority level.
```clarity
(contract-call? .portal-jump get-keeper-level)
;; Returns: uint
```

#### `get-stability()`
Returns the dimensional stability index.
```clarity
(contract-call? .portal-jump get-stability)
;; Returns: uint (0-100)
```

#### `get-jumper-stats(principal)`
Returns statistics for a specific jumper.
```clarity
(contract-call? .portal-jump get-jumper-stats 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
;; Returns: (optional { total-jumps, max-pulse, total-energy, last-jump, favorite-gate })
```

#### `has-permission(uint, principal)`
Checks if a user has access to a specific gate.
```clarity
(contract-call? .portal-jump has-permission u2 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
;; Returns: bool
```

#### `get-energy(principal)`
Returns a user's current energy reserves.
```clarity
(contract-call? .portal-jump get-energy 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
;; Returns: uint
```

#### `get-max-distance()`
Returns the maximum allowed jump distance.
```clarity
(contract-call? .portal-jump get-max-distance)
;; Returns: uint
```

### State-Changing Functions (Keeper Only)

#### `open(uint)`
Open a different dimensional gate.
```clarity
(contract-call? .portal-jump open u2)
;; Returns: (ok uint) or error
;; Errors: ERR-NO-KEY, ERR-SEALED, ERR-LOCKED, ERR-SAME-SPOT, ERR-GATE-UNSTABLE
```

#### `find-gate(uint, string-ascii, string-ascii)`
Discover and register a new gate.
```clarity
(contract-call? .portal-jump find-gate u4 "void-nexus" "Absolute nothingness beyond space-time")
;; Returns: (ok uint) or error
;; Errors: ERR-NO-KEY, ERR-BAD-GATE, ERR-ID-EXISTS
```

#### `stabilize-gate(uint, uint)`
Update the stability rating of a gate (0-100).
```clarity
(contract-call? .portal-jump stabilize-gate u2 u75)
;; Returns: (ok bool) or error
;; Errors: ERR-NO-KEY, ERR-LOCKED, ERR-INVALID-COORDS
```

#### `grant-access(uint, principal)`
Grant a user permission to use a specific gate.
```clarity
(contract-call? .portal-jump grant-access u3 'ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG)
;; Returns: (ok bool) or error
;; Errors: ERR-NO-KEY, ERR-LOCKED
```

#### `pass-key(principal)`
Transfer keeper role to new address.
```clarity
(contract-call? .portal-jump pass-key 'ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG)
;; Returns: (ok principal) or error
;; Errors: ERR-NO-KEY
```

#### `seal()`
Emergency seal all gates.
```clarity
(contract-call? .portal-jump seal)
;; Returns: (ok bool) or error
;; Errors: ERR-NO-KEY
```

#### `unseal()`
Unseal gates and resume operations.
```clarity
(contract-call? .portal-jump unseal)
;; Returns: (ok bool) or error
;; Errors: ERR-NO-KEY
```

#### `set-max-distance(uint)`
Set maximum allowed jump distance.
```clarity
(contract-call? .portal-jump set-max-distance u2000)
;; Returns: (ok uint) or error
;; Errors: ERR-NO-KEY
```

### State-Changing Functions (Anyone)

#### `jump(uint, uint)`
Jump through the currently opened gate using coordinates.
```clarity
(contract-call? .portal-jump jump u42 u137)
;; Returns: (ok uint) - the calculated pulse signature
;; Errors: ERR-SEALED, ERR-INVALID-COORDS, ERR-NO-ENERGY
```

#### `recharge(uint)`
Add energy to your reserves.
```clarity
(contract-call? .portal-jump recharge u500)
;; Returns: (ok bool) or error
;; Errors: ERR-INVALID-COORDS
```

## Usage Examples

### Basic Jump Sequence
```clarity
;; 1. Check which gate is open
(contract-call? .portal-jump which-open)
;; Returns: u1 (home-base)

;; 2. Check your energy
(contract-call? .portal-jump get-energy tx-sender)
;; Returns: u10000

;; 3. Jump through gate
(contract-call? .portal-jump jump u50 u30)
;; Returns: (ok u80) - home-base uses addition (50 + 30)

;; 4. View your jump record
(contract-call? .portal-jump peek-jump u1)
```

### Keeper Opening Dangerous Gate
```clarity
;; Keeper opens flux-zone for high-pulse generation
(contract-call? .portal-jump open u2)

;; Now jumps use exponential formula
(contract-call? .portal-jump jump u10 u5)
;; Returns: (ok u250) - flux-zone uses 10 × 5² = 250
```

### Discovering New Gate
```clarity
;; Keeper discovers new dimensional plane
(contract-call? .portal-jump find-gate u4 "crystal-matrix" "Geometric lattice dimension")

;; Set its stability
(contract-call? .portal-jump stabilize-gate u4 u85)

;; Grant access to trusted user
(contract-call? .portal-jump grant-access u4 'ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG)
```

### Managing Energy
```clarity
;; Check current energy
(contract-call? .portal-jump get-energy tx-sender)

;; Recharge if low
(contract-call? .portal-jump recharge u1000)

;; Perform energy-efficient jump
(contract-call? .portal-jump jump u5 u5)
;; Lower coordinates = less energy cost
```

## Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| u100 | ERR-NO-KEY | Caller is not the keeper |
| u101 | ERR-BAD-GATE | Invalid gate specification |
| u102 | ERR-LOCKED | Gate doesn't exist or unavailable |
| u103 | ERR-SAME-SPOT | Already at specified gate |
| u104 | ERR-ID-EXISTS | Gate ID already registered |
| u105 | ERR-SEALED | System is sealed (emergency mode) |
| u106 | ERR-INVALID-COORDS | Invalid coordinates provided |
| u107 | ERR-GATE-UNSTABLE | Gate stability too low |
| u108 | ERR-NO-ENERGY | Insufficient energy reserves |

## Data Structures

### Gate
```clarity
{
  label: (string-ascii 50),           ;; Gate name
  vibe: (string-ascii 200),           ;; Description
  unlocked: bool,                     ;; Currently accessible?
  found: uint,                        ;; Discovery block height
  jumps: uint,                        ;; Total usage count
  stability: uint,                    ;; Stability rating (0-100)
  risk-level: uint                    ;; Risk rating (0-100)
}
```

### Jump Record
```clarity
{
  gate-id: uint,                      ;; Gate used
  jumper: principal,                  ;; Who jumped
  tick: uint,                         ;; Block height
  pulse: uint,                        ;; Calculated signature
  coord-a: uint,                      ;; First coordinate
  coord-b: uint,                      ;; Second coordinate
  energy-used: uint                   ;; Energy consumed
}
```

### Jumper Statistics
```clarity
{
  total-jumps: uint,                  ;; Total jumps
  max-pulse: uint,                    ;; Highest pulse achieved
  total-energy: uint,                 ;; Total energy consumed
  last-jump: uint,                    ;; Last jump block height
  favorite-gate: uint                 ;; Most used gate
}
```

## Energy Economics

### Energy Cost Formula
```clarity
Energy Cost = ((coord-a + coord-b) × 2) / 10
```

### Examples
- Jump (10, 10): Energy = 4
- Jump (50, 50): Energy = 20
- Jump (100, 100): Energy = 40

### Strategy Tips
1. **Efficient Travel**: Use smaller coordinates when possible
2. **Recharge Regularly**: Keep reserves above 100
3. **Plan Routes**: Calculate costs before jumping
4. **Use Home-Base**: Safest and most efficient gate

## Security Considerations

1. **Gate Stability**: Gates below 30% stability cannot be opened
2. **Energy Requirements**: Must have sufficient energy reserves
3. **Distance Limits**: Cannot exceed max jump distance
4. **Keeper Authority**: Only keeper can manage gates
5. **Emergency Seal**: Keeper can lock all gates instantly

## Advanced Features

### Permission System
Keeper can grant specific users access to dangerous gates while restricting others.

### Stability Management
Gates can become unstable over time. Keeper must maintain them.

### Energy Management
Strategic energy use separates novice from expert jumpers.

## Integration Guide

### For dApp Developers
```javascript
// Connect to contract
const contractAddress = 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM.portal-jump';

// Read open gate
const openGate = await callReadOnly('which-open');

// Perform jump
await callPublic('jump', [42, 137]);

// Check stats
const stats = await callReadOnly('get-jumper-stats', [userAddress]);

// Monitor energy
const energy = await callReadOnly('get-energy', [userAddress]);
```

## Scientific Background

Based on theoretical physics concepts:
- **Many-worlds interpretation**: Multiple parallel realities
- **Quantum tunneling**: Jumping between states
- **Energy-matter equivalence**: Travel requires energy
- **Spacetime curvature**: Coordinates represent dimensional positions

## Roadmap

- [ ] Multi-gate simultaneous access
- [ ] Gate-to-gate direct jumps
- [ ] Energy marketplace
- [ ] Automated stability monitoring
- [ ] 3D coordinate system
- [ ] Time-based gate rotations
