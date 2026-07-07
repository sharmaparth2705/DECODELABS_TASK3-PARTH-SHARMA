-- =====================================================================
-- Project 3: SQL Data Analysis
-- DecodeLabs Industrial Training Kit | Batch 2026
-- Dataset: Orders (E-Commerce order log, 1,200 rows, 14 columns)
-- =====================================================================
-- Table schema (loaded from Dataset_for_Data_Analytics.xlsx):
-- Orders(
--   OrderID TEXT, Date DATE, CustomerID TEXT, Product TEXT,
--   Quantity INTEGER, UnitPrice REAL, ShippingAddress TEXT,
--   PaymentMethod TEXT, OrderStatus TEXT, TrackingNumber TEXT,
--   ItemsInCart INTEGER, CouponCode TEXT, ReferralSource TEXT,
--   TotalPrice REAL
-- )
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. SELECT — basic column selection
-- ---------------------------------------------------------------------
SELECT OrderID, Date, Product, Quantity, UnitPrice, TotalPrice
FROM Orders
LIMIT 5;


-- ---------------------------------------------------------------------
-- 2. WHERE — row-level filtering
-- Q: Which delivered orders exceeded $2,000?
-- ---------------------------------------------------------------------
SELECT OrderID, Product, TotalPrice, OrderStatus
FROM Orders
WHERE OrderStatus = 'Delivered' AND TotalPrice > 2000
ORDER BY TotalPrice DESC
LIMIT 10;


-- ---------------------------------------------------------------------
-- 3. GROUP BY + COUNT — order volume by product
-- ---------------------------------------------------------------------
SELECT Product, COUNT(*) AS TotalOrders
FROM Orders
GROUP BY Product
ORDER BY TotalOrders DESC;


-- ---------------------------------------------------------------------
-- 4. GROUP BY + SUM/AVG — revenue and average order value by product
-- ---------------------------------------------------------------------
SELECT Product,
       SUM(TotalPrice) AS TotalRevenue,
       ROUND(AVG(TotalPrice), 2) AS AvgOrderValue
FROM Orders
GROUP BY Product
ORDER BY TotalRevenue DESC;


-- ---------------------------------------------------------------------
-- 5. GROUP BY — revenue by payment method
-- ---------------------------------------------------------------------
SELECT PaymentMethod,
       COUNT(*) AS OrderCount,
       SUM(TotalPrice) AS Revenue
FROM Orders
GROUP BY PaymentMethod
ORDER BY Revenue DESC;


-- ---------------------------------------------------------------------
-- 6. Scalar subquery — percentage of total per order status
-- ---------------------------------------------------------------------
SELECT OrderStatus,
       COUNT(*) AS Orders,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM Orders), 2) AS PctOfTotal
FROM Orders
GROUP BY OrderStatus
ORDER BY Orders DESC;


-- ---------------------------------------------------------------------
-- 7. HAVING — filter aggregated groups
-- Q: Which products generate more than $150,000 in total revenue?
-- ---------------------------------------------------------------------
SELECT Product,
       SUM(TotalPrice) AS Revenue,
       COUNT(*) AS Orders
FROM Orders
GROUP BY Product
HAVING SUM(TotalPrice) > 150000
ORDER BY Revenue DESC;


-- ---------------------------------------------------------------------
-- 8. GROUP BY — referral source performance
-- ---------------------------------------------------------------------
SELECT ReferralSource,
       COUNT(*) AS Orders,
       ROUND(AVG(TotalPrice), 2) AS AvgOrderValue,
       SUM(TotalPrice) AS TotalRevenue
FROM Orders
GROUP BY ReferralSource
ORDER BY TotalRevenue DESC;


-- ---------------------------------------------------------------------
-- 9. GROUP BY + COALESCE — coupon usage (including orders with no coupon)
-- ---------------------------------------------------------------------
SELECT COALESCE(CouponCode, 'No Coupon') AS Coupon,
       COUNT(*) AS Orders,
       ROUND(AVG(TotalPrice), 2) AS AvgOrderValue
FROM Orders
GROUP BY Coupon
ORDER BY Orders DESC;


-- ---------------------------------------------------------------------
-- 10. GROUP BY + ORDER BY + LIMIT — top 10 customers by spend
-- ---------------------------------------------------------------------
SELECT CustomerID,
       COUNT(*) AS OrdersPlaced,
       SUM(TotalPrice) AS TotalSpent
FROM Orders
GROUP BY CustomerID
ORDER BY TotalSpent DESC
LIMIT 10;


-- ---------------------------------------------------------------------
-- 11. Date functions — monthly sales trend
-- ---------------------------------------------------------------------
SELECT strftime('%Y-%m', Date) AS Month,
       COUNT(*) AS Orders,
       SUM(TotalPrice) AS Revenue
FROM Orders
GROUP BY Month
ORDER BY Month;


-- ---------------------------------------------------------------------
-- 12. WHERE + GROUP BY (multi-column) — cancelled/returned orders by payment method
-- ---------------------------------------------------------------------
SELECT PaymentMethod, OrderStatus, COUNT(*) AS Orders
FROM Orders
WHERE OrderStatus IN ('Cancelled', 'Returned')
GROUP BY PaymentMethod, OrderStatus
ORDER BY PaymentMethod, Orders DESC;
