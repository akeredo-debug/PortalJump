;; PortalJump Smart Contract
;; Advanced reality hopping and dimensional travel system
;; Version 1.0.0

;; ============================================================================
;; Error Constants
;; ============================================================================
(define-constant ERR-NO-KEY (err u100))
(define-constant ERR-BAD-GATE (err u101))
(define-constant ERR-LOCKED (err u102))
(define-constant ERR-SAME-SPOT (err u103))
(define-constant ERR-ID-EXISTS (err u104))
(define-constant ERR-SEALED (err u105))
(define-constant ERR-INVALID-COORDS (err u106))
(define-constant ERR-GATE-UNSTABLE (err u107))
(define-constant ERR-NO-ENERGY (err u108))

;; ============================================================================
;; Data Variables
;; ============================================================================

;; Keeper who manages the portal system
(define-data-var keeper principal tx-sender)

;; Currently opened gate
(define-data-var open-gate uint u1)

;; Total number of gates discovered
(define-data-var gate-count uint u3)

;; System seal status for emergency lockdown
(define-data-var sealed bool false)

;; Total energy consumed by all jumps
(define-data-var total-energy uint u0)

;; Keeper's authority level
(define-data-var keeper-level uint u10)

;; Dimensional stability index
(define-data-var stability-index uint u100)

;; Maximum allowed jump distance
(define-data-var max-jump-distance uint u1000)

;; ============================================================================
;; Data Maps
;; ============================================================================

;; Gate definitions with detailed properties
(define-map gates
  uint
  {
    label: (string-ascii 50),
    vibe: (string-ascii 200),
    unlocked: bool,
    found: uint,
    jumps: uint,
    stability: uint,
    risk-level: uint
  }
)

;; Detailed jump logs with coordinates
(define-map jumps
  uint
  {
    gate-id: uint,
    jumper: principal,
    tick: uint,
    pulse: uint,
    coord-a: uint,
    coord-b: uint,
    energy-used: uint
  }
)

;; Jumper statistics and history
(define-map jumper-stats
  principal
  {
    total-jumps: uint,
    max-pulse: uint,
    total-energy: uint,
    last-jump: uint,
    favorite-gate: uint
  }
)

;; Gate access permissions
(define-map gate-permissions
  { gate-id: uint, user: principal }
  bool
)

;; Energy reserves per user
(define-map energy-reserves
  principal
  uint
)

;; ============================================================================
;; Counters
;; ============================================================================

;; Total number of jumps performed
(define-data-var jump-tally uint u0)

;; ============================================================================
;; Initial Setup
;; ============================================================================

;; Initialize default gates
(map-set gates u1 {
  label: "home-base",
  vibe: "Stable normal reality with consistent physical laws",
  unlocked: true,
  found: block-height,
  jumps: u0,
  stability: u100,
  risk-level: u0
})

(map-set gates u2 {
  label: "flux-zone", 
  vibe: "Probability chaos field where outcomes fluctuate wildly",
  unlocked: false,
  found: block-height,
  jumps: u0,
  stability: u60,
  risk-level: u40
})

(map-set gates u3 {
  label: "dark-well",
  vibe: "Inverted physics pocket with reversed causality",
  unlocked: false,
  found: block-height,
  jumps: u0,
  stability: u30,
  risk-level: u70
})

;; Grant keeper initial energy
(map-set energy-reserves tx-sender u10000)

;; ============================================================================
;; Private Helper Functions
;; ============================================================================

;; Verify keeper authorization
(define-private (has-key (who principal))
  (is-eq who (var-get keeper))
)

;; Check if system is operational
(define-private (system-operational)
  (not (var-get sealed))
)

;; Calculate energy cost based on coordinates
(define-private (calc-energy-cost (a uint) (b uint))
  (let
    (
      (distance (+ a b))
      (complexity (* distance u2))
    )
    (/ complexity u10)
  )
)

;; Update jumper statistics
(define-private (update-jumper-stats (jumper principal) (pulse uint) (energy uint) (gate-id uint))
  (let
    (
      (current-stats (default-to 
        { total-jumps: u0, max-pulse: u0, total-energy: u0, last-jump: u0, favorite-gate: u1 }
        (map-get? jumper-stats jumper)))
      (new-total (+ (get total-jumps current-stats) u1))
      (new-max (if (> pulse (get max-pulse current-stats)) pulse (get max-pulse current-stats)))
      (new-energy (+ (get total-energy current-stats) energy))
    )
    (map-set jumper-stats jumper {
      total-jumps: new-total,
      max-pulse: new-max,
      total-energy: new-energy,
      last-jump: block-height,
      favorite-gate: gate-id
    })
  )
)

;; Validate gate stability
(define-private (gate-stable? (gate-id uint))
  (match (map-get? gates gate-id)
    gate-data (>= (get stability gate-data) u30)
    false
  )
)

;; ============================================================================
;; Read-Only Functions
;; ============================================================================

;; Get currently open gate
(define-read-only (which-open)
  (var-get open-gate)
)

;; Get specific gate information
(define-read-only (peek-gate (id uint))
  (map-get? gates id)
)

;; List all gates
(define-read-only (all-gates)
  (list
    (peek-gate u1)
    (peek-gate u2)
    (peek-gate u3)
  )
)

;; Get jump details
(define-read-only (peek-jump (id uint))
  (map-get? jumps id)
)

;; Get total jumps
(define-read-only (total-jumps)
  (var-get jump-tally)
)

;; Get keeper
(define-read-only (who-keeps)
  (var-get keeper)
)

;; Check if sealed
(define-read-only (is-sealed)
  (var-get sealed)
)

;; Get total gates
(define-read-only (get-gate-count)
  (var-get gate-count)
)

;; Get total energy consumed
(define-read-only (get-total-energy)
  (var-get total-energy)
)

;; Get keeper authority level
(define-read-only (get-keeper-level)
  (var-get keeper-level)
)

;; Get stability index
(define-read-only (get-stability)
  (var-get stability-index)
)

;; Get jumper statistics
(define-read-only (get-jumper-stats (jumper principal))
  (map-get? jumper-stats jumper)
)

;; Check gate permission
(define-read-only (has-permission (gate-id uint) (user principal))
  (default-to false (map-get? gate-permissions { gate-id: gate-id, user: user }))
)

;; Get user energy reserves
(define-read-only (get-energy (user principal))
  (default-to u0 (map-get? energy-reserves user))
)

;; Get max jump distance
(define-read-only (get-max-distance)
  (var-get max-jump-distance)
)

;; ============================================================================
;; Public Functions - Keeper Only
;; ============================================================================

;; Open a different gate
(define-public (open (new-id uint))
  (let
    (
      (who tx-sender)
      (curr (var-get open-gate))
      (info (map-get? gates new-id))
    )
    (asserts! (has-key who) ERR-NO-KEY)
    (asserts! (system-operational) ERR-SEALED)
    (asserts! (is-some info) ERR-LOCKED)
    (asserts! (not (is-eq curr new-id)) ERR-SAME-SPOT)
    (asserts! (gate-stable? new-id) ERR-GATE-UNSTABLE)
    
    ;; Close current gate
    (match (map-get? gates curr)
      old (map-set gates curr 
        (merge old { unlocked: false }))
      false
    )
    
    ;; Open new gate and increment usage
    (match info
      fresh (map-set gates new-id
        (merge fresh { 
          unlocked: true,
          jumps: (+ (get jumps fresh) u1)
        }))
      false
    )
    
    ;; Set open gate
    (var-set open-gate new-id)
    
    (ok new-id)
  )
)

;; Discover and register new gate
(define-public (find-gate (id uint) (label (string-ascii 50)) (vibe (string-ascii 200)))
  (let
    (
      (who tx-sender)
    )
    (asserts! (has-key who) ERR-NO-KEY)
    (asserts! (> (len label) u0) ERR-BAD-GATE)
    (asserts! (is-none (map-get? gates id)) ERR-ID-EXISTS)
    
    (map-set gates id {
      label: label,
      vibe: vibe,
      unlocked: false,
      found: block-height,
      jumps: u0,
      stability: u50,
      risk-level: u50
    })
    
    ;; Increment gate count
    (var-set gate-count (+ (var-get gate-count) u1))
    
    (ok id)
  )
)

;; Update gate stability
(define-public (stabilize-gate (gate-id uint) (new-stability uint))
  (let
    (
      (who tx-sender)
      (gate-data (map-get? gates gate-id))
    )
    (asserts! (has-key who) ERR-NO-KEY)
    (asserts! (is-some gate-data) ERR-LOCKED)
    (asserts! (<= new-stability u100) ERR-INVALID-COORDS)
    
    (match gate-data
      data (map-set gates gate-id (merge data { stability: new-stability }))
      false
    )
    
    (ok true)
  )
)

;; Grant gate access to user
(define-public (grant-access (gate-id uint) (user principal))
  (let
    (
      (who tx-sender)
    )
    (asserts! (has-key who) ERR-NO-KEY)
    (asserts! (is-some (map-get? gates gate-id)) ERR-LOCKED)
    
    (map-set gate-permissions { gate-id: gate-id, user: user } true)
    (ok true)
  )
)

;; Transfer keeper role
(define-public (pass-key (new-keeper principal))
  (let
    (
      (who tx-sender)
    )
    (asserts! (has-key who) ERR-NO-KEY)
    (var-set keeper new-keeper)
    (ok new-keeper)
  )
)

;; Seal all gates (emergency)
(define-public (seal)
  (let
    (
      (who tx-sender)
    )
    (asserts! (has-key who) ERR-NO-KEY)
    (var-set sealed true)
    (ok true)
  )
)

;; Unseal gates
(define-public (unseal)
  (let
    (
      (who tx-sender)
    )
    (asserts! (has-key who) ERR-NO-KEY)
    (var-set sealed false)
    (ok true)
  )
)

;; Set max jump distance
(define-public (set-max-distance (distance uint))
  (let
    (
      (who tx-sender)
    )
    (asserts! (has-key who) ERR-NO-KEY)
    (var-set max-jump-distance distance)
    (ok distance)
  )
)

;; ============================================================================
;; Public Functions - Anyone
;; ============================================================================

;; Jump through current gate
(define-public (jump (pos-a uint) (pos-b uint))
  (let
    (
      (curr (var-get open-gate))
      (id (+ (var-get jump-tally) u1))
      (sig (calc-pulse curr pos-a pos-b))
      (energy-cost (calc-energy-cost pos-a pos-b))
      (user-energy (get-energy tx-sender))
      (jump-distance (+ pos-a pos-b))
    )
    (asserts! (system-operational) ERR-SEALED)
    (asserts! (> pos-a u0) ERR-INVALID-COORDS)
    (asserts! (> pos-b u0) ERR-INVALID-COORDS)
    (asserts! (<= jump-distance (var-get max-jump-distance)) ERR-INVALID-COORDS)
    (asserts! (>= user-energy energy-cost) ERR-NO-ENERGY)
    
    ;; Deduct energy cost
    (map-set energy-reserves tx-sender (- user-energy energy-cost))
    
    ;; Increment jump tally
    (var-set jump-tally id)
    
    ;; Log jump
    (map-set jumps id {
      gate-id: curr,
      jumper: tx-sender,
      tick: block-height,
      pulse: sig,
      coord-a: pos-a,
      coord-b: pos-b,
      energy-used: energy-cost
    })
    
    ;; Update statistics
    (update-jumper-stats tx-sender sig energy-cost curr)
    
    ;; Update total energy
    (var-set total-energy (+ (var-get total-energy) energy-cost))
    
    (ok sig)
  )
)

;; Recharge energy reserves
(define-public (recharge (amount uint))
  (let
    (
      (user tx-sender)
      (current-energy (get-energy user))
    )
    (asserts! (> amount u0) ERR-INVALID-COORDS)
    
    (map-set energy-reserves user (+ current-energy amount))
    (ok true)
  )
)

;; ============================================================================
;; Private Calculation Functions
;; ============================================================================

;; Calculate pulse signature based on gate
(define-private (calc-pulse (gate uint) (a uint) (b uint))
  (if (is-eq gate u1)
    ;; Home-base: linear
    (+ a b)
    (if (is-eq gate u2)
      ;; Flux-zone: exponential
      (* a (* b b))
      ;; Dark-well: inverted
      (+ (* a u2) (/ b u2))
    )
  )
)