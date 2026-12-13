# Indian E-Commerce Sales Analysis

## Business insights

**Reporting period:** January 2024–December 2025  
**Currency:** Indian rupees (₹); ₹1 crore = ₹10 million  
**Tools:** Power BI, CSV data analysis  
**Dataset:** 250,000 transaction records, 40,000 customer records, and 2,000 product records

## Executive summary

The dashboard presents **₹474.16 crore** in revenue across 2024–2025, with almost no year-over-year change: **₹237.27 crore in 2024** and **₹236.89 crore in 2025** (−0.16%). Electronics is the largest category in the dashboard, contributing **₹344.33 crore (72.6%)** of displayed revenue. The customer base is concentrated in the 26–35 age group and the Platinum tier, while UPI is the most common payment method.

The source files reveal an important reporting issue: customer `Total_Spent` sums to **₹474.16 crore**, matching the dashboard headline, while transaction `Total_Amount` sums to **₹593.07 crore**. These are different revenue bases. The headline and category findings below are therefore labeled as **dashboard-reported** and should not be treated as reconciled transaction revenue until the measures are aligned.

## Key metrics

| Metric | Value | Basis |
|---|---:|---|
| Dashboard revenue | ₹474.16 Cr | Dashboard; matches sum of customer `Total_Spent` |
| Transaction `Total_Amount` | ₹593.07 Cr | Sum across 250,000 sales records |
| Revenue, 2024 / 2025 | ₹237.27 Cr / ₹236.89 Cr | Dashboard annual figures |
| YoY revenue change | −0.16% | Dashboard calculation |
| Transaction records | 250,000 | Sales CSV row count; one unique order ID per row |
| Delivered orders | 200,139 | Sales CSV status count; aligns with rounded dashboard order KPI |
| Cancelled / returned orders | 12,507 / 12,493 | Sales CSV status counts |
| Customers | 40,000 | Customers CSV row count |
| Repeat customers | 38,406 (96.0%) | Customers with `Total_Orders` greater than one |
| Quantity across sales rows | 312,395 units | Sum of sales `Quantity` |
| Products / categories | 2,000 / 7 | Products CSV |
| Average product rating | 4.40 / 5 | Mean of product `Avg_Rating` |

## Business insights

### Revenue is nearly flat in the dashboard

Dashboard revenue declined by **₹0.38 crore (0.16%)** from 2024 to 2025. Monthly dashboard revenue ranges from **₹18.15 crore in February 2025** to **₹20.76 crore in August 2024**. The visuals alone do not explain the movement; a month-over-month and year-over-year breakdown by product, price, units, and promotion would help isolate the drivers.

### Electronics is the main revenue concentration

The dashboard attributes **₹344.33 crore**, about **72.6%** of its total, to Electronics. Home and Sports are the next visible categories at **₹57.33 crore** and **₹37.94 crore**. The leading visible brands are HP (**₹75.49 crore**), Noise (**₹72.95 crore**), and boAt (**₹67.24 crore**).

Product leaders differ by measure. Noise Watch V1 leads the visible product revenue chart (**₹15.49 crore**), while boAt Headphones V6 leads the unit-sales chart (**2.8K units**). Protect availability of major Electronics sellers while evaluating cross-sell opportunities in smaller categories. Compare margin, return rate, and stock coverage before expanding or discounting.

### UPI leads payment activity

The source sales file records **128,474 UPI**, **82,093 COD**, **28,856 debit-card**, and **10,577 credit-card** transactions. UPI accounts for **51.4%** of all 250,000 records, and COD for **32.8%**. Keep UPI checkout reliable and assess whether targeted prepaid incentives improve net outcomes for COD orders. Evaluate conversion, cancellations, fulfillment cost, and margin together.

### The customer base centers on young adults and Platinum members

Customers aged **26–35** form the largest segment (**14,059; 35.1%**), followed by ages 18–25 (**9,876**) and 36–45 (**8,011**). Platinum members total **27,349 (68.4%)**, versus 6,692 Gold and 5,959 Silver customers. The source customer data identifies **38,406 customers with more than one order** (96.0%). This rate is based on the customer table’s `Total_Orders` field; the dashboard separately shows a rounded repeat-customer rate of 0.99, so the two definitions should be reconciled.

These segments are useful for retention and cross-sell tests. Compare order frequency, spend, and margin by age and tier before tailoring offers; the dashboard’s counts alone do not establish which cohort is most profitable.

### Cancellations and returns merit operational review

The sales file contains **12,507 cancelled** and **12,493 returned** records, or about **5.0% each** of all transaction rows. These are record-level shares, not necessarily final order cancellation or return rates unless every row represents one order and the status categories are mutually exclusive at the intended reporting grain. Review rates and associated value by state, payment mode, product, and delivery time to locate operational opportunities.

### Product ratings are favorable on average

The products file has a mean listed rating of **4.40 out of 5**. The dashboard’s visible top-rated products are around 4.5–4.6, and leading review counts range from about 900 to 1,300. Use ratings with review volume, recency, returns, and verified-purchase status to prioritize products; a high average alone is not a complete quality measure.

## Recommended next steps

1. **Standardize revenue.** Document the business definition for revenue, then reconcile customer `Total_Spent`, sales `Order_Value`, sales `Total_Amount`, shipping, and discounts. Publish one measure consistently across all report pages.
2. **Align reporting grain and status filters.** Label whether a visual counts transaction rows, unique orders, delivered orders, or units. Apply consistent date and status filters to order, payment, cancellation, and revenue KPIs.
3. **Investigate the flat year-over-year trend.** Decompose annual and monthly changes into order volume, units per order, price, product mix, and discounting.
4. **Measure cancellation and return impact.** Calculate rates using a documented denominator and quantify lost or recovered value by product, state, payment mode, and delivery performance.
5. **Manage category concentration.** Protect availability and customer experience in Electronics; test category growth elsewhere only where margin and demand data support it.
6. **Develop segment-level retention tests.** Compare customer frequency and contribution by age group and tier, then test targeted campaigns with holdout groups.

## Data notes

- The dashboard’s **₹474.16 crore** headline equals the sum of customer `Total_Spent` (**₹4,741,566,354.41**). It does not equal the sum of transaction `Total_Amount` (**₹5,930,693,254.30**). The difference is **₹118.91 crore**.
- Sales `Order_Value` sums to **₹5,991,965,548.01**, also distinct from both measures above. Do not describe these measures interchangeably as revenue without confirming their definitions.
- Sales rows total **250,000** and each `Order_ID` is unique. The 200,139 delivered records match the overview’s rounded 200K order KPI. The product and customer pages show other totals, likely reflecting different measures or filters; label each visual’s grain.
- Customer `Total_Orders` sums to **200,139**, which matches delivered sales records, although the sales file contains 250,000 records across all statuses. Confirm how customer totals treat non-delivered records.
- Customer `Total_Spent` and annual dashboard revenue appear to use a customer-level aggregation; transaction-level records do not reproduce the annual dashboard figures using `Total_Amount`.
- Dashboard visuals show rounded values and selected categories/products. All ranking callouts are limited to values visible in the supplied screenshots.

## Project note

This report combines dashboard interpretation with checks against the supplied CSV files. Dashboard values are identified as such; source-file counts and sums are calculated directly from the CSVs. The revenue-basis discrepancy remains unresolved, so dashboard revenue insights are descriptive rather than a verified financial statement.
