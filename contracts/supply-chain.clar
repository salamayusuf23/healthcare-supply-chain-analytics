(define-constant ERR-UNAUTHORIZED (err u100))
(define-constant ERR-NOT-FOUND (err u101))
(define-constant ERR-INVALID-VALUE (err u102))

(define-data-var chain-admin principal tx-sender)

(define-map supplier-profiles
  { supplier-id: uint }
  {
    supplier-name: (string-ascii 100),
    category: (string-ascii 50),
    contract-value: uint,
    performance-rating: uint,
    compliance-status: (string-ascii 20)
  }
)

(define-map spend-analysis
  { supplier-id: uint, analysis-id: uint }
  {
    period: uint,
    total-spend: uint,
    unit-cost: uint,
    quantity-purchased: uint,
    variance-percent: uint
  }
)

(define-map utilization-tracking
  { item-id: uint, tracking-id: uint }
  {
    item-name: (string-ascii 100),
    stock-level: uint,
    usage-rate: uint,
    lead-time-days: uint,
    reorder-point: uint
  }
)

(define-map contract-compliance
  { supplier-id: uint, compliance-id: uint }
  {
    audit-date: uint,
    compliance-score: uint,
    issues-found: uint,
    corrective-actions: (string-ascii 100)
  }
)

(define-map savings-identification
  { opportunity-id: uint }
  {
    savings-type: (string-ascii 50),
    estimated-savings: uint,
    implementation-cost: uint,
    priority-level: uint,
    status: (string-ascii 20)
  }
)

(define-data-var next-supplier-id uint u0)
(define-data-var next-analysis-id uint u0)
(define-data-var next-tracking-id uint u0)
(define-data-var next-compliance-id uint u0)
(define-data-var next-opportunity-id uint u0)

(define-public (register-supplier (name (string-ascii 100)) (category (string-ascii 50)) (contract-value uint))
  (let ((supplier-id (var-get next-supplier-id)))
    (begin
      (map-insert supplier-profiles
        { supplier-id: supplier-id }
        {
          supplier-name: name,
          category: category,
          contract-value: contract-value,
          performance-rating: u100,
          compliance-status: "active"
        }
      )
      (var-set next-supplier-id (+ supplier-id u1))
      (ok supplier-id)
    )
  )
)

(define-public (record-spend-analysis (supplier-id uint) (period uint) (total uint) (unit-cost uint) (qty uint) (variance uint))
  (let ((analysis-id (var-get next-analysis-id)))
    (begin
      (map-insert spend-analysis
        { supplier-id: supplier-id, analysis-id: analysis-id }
        {
          period: period,
          total-spend: total,
          unit-cost: unit-cost,
          quantity-purchased: qty,
          variance-percent: variance
        }
      )
      (var-set next-analysis-id (+ analysis-id u1))
      (ok analysis-id)
    )
  )
)

(define-public (track-item-utilization (item-name (string-ascii 100)) (stock uint) (usage-rate uint) (lead-time uint) (reorder uint))
  (let ((tracking-id (var-get next-tracking-id)))
    (begin
      (map-insert utilization-tracking
        { item-id: tracking-id, tracking-id: tracking-id }
        {
          item-name: item-name,
          stock-level: stock,
          usage-rate: usage-rate,
          lead-time-days: lead-time,
          reorder-point: reorder
        }
      )
      (var-set next-tracking-id (+ tracking-id u1))
      (ok tracking-id)
    )
  )
)

(define-public (record-compliance-audit (supplier-id uint) (audit-date uint) (score uint) (issues uint) (actions (string-ascii 100)))
  (let ((compliance-id (var-get next-compliance-id)))
    (begin
      (map-insert contract-compliance
        { supplier-id: supplier-id, compliance-id: compliance-id }
        {
          audit-date: audit-date,
          compliance-score: score,
          issues-found: issues,
          corrective-actions: actions
        }
      )
      (var-set next-compliance-id (+ compliance-id u1))
      (ok compliance-id)
    )
  )
)

(define-public (identify-savings-opportunity (savings-type (string-ascii 50)) (estimated-savings uint) (impl-cost uint) (priority uint))
  (let ((opportunity-id (var-get next-opportunity-id)))
    (begin
      (map-insert savings-identification
        { opportunity-id: opportunity-id }
        {
          savings-type: savings-type,
          estimated-savings: estimated-savings,
          implementation-cost: impl-cost,
          priority-level: priority,
          status: "identified"
        }
      )
      (var-set next-opportunity-id (+ opportunity-id u1))
      (ok opportunity-id)
    )
  )
)

(define-read-only (get-supplier (supplier-id uint))
  (map-get? supplier-profiles { supplier-id: supplier-id })
)

(define-read-only (get-spend-analysis (supplier-id uint) (analysis-id uint))
  (map-get? spend-analysis { supplier-id: supplier-id, analysis-id: analysis-id })
)

(define-read-only (get-utilization (item-id uint) (tracking-id uint))
  (map-get? utilization-tracking { item-id: item-id, tracking-id: tracking-id })
)

(define-read-only (get-compliance (supplier-id uint) (compliance-id uint))
  (map-get? contract-compliance { supplier-id: supplier-id, compliance-id: compliance-id })
)

(define-read-only (get-savings-opportunity (opportunity-id uint))
  (map-get? savings-identification { opportunity-id: opportunity-id })
)