# 5–10 Minute Walkthrough Recording Guide

The assignment requires a 5–10 minute recording narrated in your own voice. Use this as a checklist; demonstrate the running application rather than reading code line by line.

1. **Introduction (30 seconds):** State the problem: each merchant owns plans and customers; customer usage is collected and billed with included units and overage.
2. **Database (1 minute):** Show the migrations or database tables: merchants, plans, customers, subscriptions, usage_events, daily_usages, invoices and invoice_lines. Explain the merchant-scoped unique idempotency key and the main indexes.
3. **Usage API (1 minute):** Send `POST /api/usage` with a valid merchant key. Send the exact same request again and show that the second response is marked duplicate and the row count does not increase.
4. **Aggregation (1 minute):** Run `php artisan billing:aggregate-daily`, then `php artisan queue:work --once`. Show raw events rolled up into daily_usages. Explain the bounded batch size and asynchronous job.
5. **Plan change and billing (1–2 minutes):** Demonstrate the plan-change endpoint on a test subscription, then explain that invoices split the billing cycle into plan-effective segments and calculate prorated base fee, included allowance and overage.
6. **Dashboard (1 minute):** Open `/dashboard/{merchantId}` and show top five customers, projected overage revenue and customers with usage drops greater than 50% month over month. Also show the JSON dashboard endpoint.
7. **Tests and scale (1 minute):** Run `php artisan test`. Explain the 50 lakh+ strategy: raw append table, composite indexes, chunked aggregation, daily rollup, optional date partitioning and archival.
8. **Close (30 seconds):** Summarize trade-offs and mention the README assumptions and remaining production hardening.

Use your own voice and your own recording. The generated project cannot create or submit the required video on your behalf.
