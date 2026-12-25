# Subscription Billing & Usage-Metering System

A Laravel 11 / PHP 8.2+ backend for the Mallow Technologies Senior Laravel Developer mini task.

## Features
- Tenant isolation using merchant API keys (`X-Merchant-Key`).
- Merchant-owned plans, customers and subscriptions.
- High-throughput usage ingestion with a unique `(merchant_id, idempotency_key)` constraint.
- Chunked daily aggregation using queued jobs.
- Invoice calculation: base fee, prorated included allowance, overage and mid-cycle start proration.
- Redis plan cache (10-minute TTL) and API rate limit (120 requests/minute per merchant API key (falls back to IP) by default).
- Dashboard: top five monthly customers, projected overage revenue and >50% month-over-month usage drops.
- Unit and feature tests.

## Requirements
PHP 8.2+, Composer, MySQL 8+ (or SQLite for tests), Redis (optional but recommended).

## Install
```bash
composer install
cp .env.example .env
php artisan key:generate
# Create database subscription_billing and update .env credentials
php artisan migrate --seed
php artisan serve
```
In another terminal run the queue worker:
```bash
php artisan queue:work --tries=3
```
Run tests:
```bash
php artisan test
```

## Demo data
Seeder creates Acme Corp, a Growth Monthly plan, eight customers, subscriptions and sample usage. Demo API key: `demo_merchant_key_123456789`.
Open `http://127.0.0.1:8000/dashboard/1` after seeding (merchant ID may differ if database is not empty).

## API
### Record usage
`POST /api/usage`
Headers: `X-Merchant-Key: demo_merchant_key_123456789`, `Accept: application/json`
```json
{
  "customer_id": 1,
  "idempotency_key": "api-call-2026-00001",
  "quantity": 25,
  "occurred_at": "2026-12-24T09:30:00Z"
}
```
First request returns 201. A retry with the same idempotency key for that merchant returns 200 and does not create another event. A unique database index is the final concurrency-safe guard.

### Merchant dashboard
`GET /api/merchants/1/dashboard` with the same merchant key header.

### Change a subscription plan
`POST /api/subscriptions/1/change-plan` with JSON `{'plan_id': 2, 'effective_at': '2026-12-24'}`. The effective date must be inside the current period. The service records the old/new plan and remaining-period credit/charge, then invoices usage and base fees as separate plan-effective segments. Changing monthly to yearly (or vice versa) mid-period is intentionally rejected; schedule it for renewal.

## Billing rules / assumptions
1. A billing period is represented by `current_period_start` and `current_period_end` on a subscription. Dates are inclusive for allowance and proration calculations.
2. If a subscription starts mid-cycle, both base price and included units are prorated by active calendar days / total calendar days. Included units are rounded down to avoid granting more than the prorated allowance.
3. Overage = `max(0, measured units - prorated included units)`. Overage amount = overage units × plan overage rate.
4. A plan change is recorded in `subscription_plan_changes`. Invoice generation splits the cycle into plan-effective date segments and calculates each segment's prorated base fee, included allowance and overage. Billing-cycle changes are rejected mid-period and should take effect at renewal.
5. Invoice generation is idempotent through a unique subscription + period constraint and a transaction/row lock.
6. Usage events are accepted with an event timestamp. Late-arriving events should be accepted and included in the next aggregation run; production deployments should define a close/finalization window before issuing invoices.

## Data model and 50L+ event strategy
- `usage_events`: append-oriented fact table. Unique merchant/idempotency key prevents duplicate counting. Indexes support tenant/date/customer reporting and unaggregated batch scans.
- `daily_usages`: compact rollup keyed by merchant/customer/day; dashboard and billing queries read this instead of scanning raw events.
- `subscriptions`, `plans`, `customers`, `merchants`: normalized reference entities.
- `invoices` and `invoice_lines`: immutable billing snapshots and line items.

For 50 lakh+ rows: use MySQL InnoDB, batch inserts, queue workers, bounded chunk sizes (5,000), composite indexes aligned to queries, and retain raw events for an agreed retention period. Consider monthly RANGE partitioning by `event_date` once data volume warrants it; MySQL partitioning requires all unique keys to include the partition key, so redesign idempotency uniqueness (e.g. include event month) or keep idempotency in a separate deduplication table. At higher scale, stream events through Kafka/SQS, aggregate per tenant/day asynchronously, and archive old raw events to object storage. Monitor slow queries and index cardinality. Avoid querying raw events for dashboard metrics.

## Cache invalidation
`PlanCache` caches merchant-scoped plan pricing for 600 seconds. Any plan update endpoint/service must call `PlanCache::forget($merchantId, $planId)` after a successful database commit. Tenant ID is part of the cache key to prevent cross-tenant leakage. A production implementation should centralize plan mutations in a service/observer and invalidate on create/update/delete.

## Queue and scheduling
`billing:aggregate-daily` dispatches `AggregateUsageJob`; `billing:generate-invoices` dispatches `GenerateInvoicesJob`. Schedule these commands via Laravel scheduler (see `routes/console.php`) and configure the server cron to run `php artisan schedule:run` every minute.

## Prompt log and walkthrough submission
See `/prompts/AI_PROMPT_LOG.md`. The assignment explicitly requires a 5–10 minute narrated screen recording and a private GitHub repository shared with HR. Record your own walkthrough and share the video with the HR email addresses; this archive cannot create or submit those external assets.

## Important implementation note
This is a take-home assignment starter intended for review and local demonstration, not a payment-processing production service. Before production, add authentication/authorization for dashboard users, plan CRUD with cache invalidation, robust transactional aggregation with row claiming/locking for parallel workers, plan-change segment billing, invoice PDF/email/payment integration, and observability.
