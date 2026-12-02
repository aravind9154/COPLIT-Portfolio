-- SQLite 3; synthetic checkout cohort; run: sqlite3 :memory: < analytics.sql
CREATE TABLE checkouts(id INTEGER PRIMARY KEY, device TEXT NOT NULL, guest INTEGER NOT NULL CHECK(guest IN (0,1)), completed INTEGER NOT NULL CHECK(completed IN (0,1)), order_value INTEGER NOT NULL);
INSERT INTO checkouts VALUES (1,'mobile',1,1,1500),(2,'mobile',1,0,0),(3,'mobile',0,0,0),(4,'mobile',1,1,1200),(5,'mobile',0,0,0),(6,'desktop',1,1,1800),(7,'desktop',0,1,1500),(8,'desktop',0,0,0),(9,'desktop',1,0,0),(10,'desktop',0,1,2000);
SELECT COUNT(*) AS starts,SUM(completed) AS orders,ROUND(100.0*SUM(completed)/NULLIF(COUNT(*),0),2) AS completion_pct,SUM(order_value) AS revenue FROM checkouts;
SELECT device,COUNT(*) AS starts,SUM(completed) AS orders,ROUND(100.0*SUM(completed)/NULLIF(COUNT(*),0),2) AS completion_pct FROM checkouts GROUP BY device;
SELECT guest,COUNT(*) AS starts,SUM(completed) AS orders,ROUND(100.0*SUM(completed)/NULLIF(COUNT(*),0),2) AS completion_pct FROM checkouts GROUP BY guest;
-- Expected overall: 10 starts, 5 orders, 50%, INR 8000. No causal inference.
