-- Report 1: Filtered detail
SELECT s.sale_id, s.sale_date, p.product_name, s.quantity, s.unit_price, s.quantity*s.unit_price AS sale_value FROM sales s JOIN products p USING(product_id) WHERE s.region='North' AND s.sale_date >= '2026-01-01' AND s.sale_date < '2026-02-01' ORDER BY s.sale_date,s.sale_id;
-- Report 2: Top sales
SELECT s.sale_id,p.product_name,s.quantity*s.unit_price AS sale_value FROM sales s JOIN products p USING(product_id) ORDER BY sale_value DESC,s.sale_id ASC LIMIT 5;
-- Report 3: Overall KPIs
SELECT SUM(quantity*unit_price) AS revenue, SUM(quantity) AS units, COUNT(*) AS sales_count, ROUND(AVG(quantity*unit_price),2) AS average_sale_value FROM sales;
-- Report 4: Regional KPIs
SELECT COALESCE(region,'Unknown') AS region_name,SUM(quantity*unit_price) AS revenue,SUM(quantity) AS units,COUNT(*) AS sales_count,ROUND(AVG(quantity*unit_price),2) AS average_sale_value FROM sales GROUP BY COALESCE(region,'Unknown') ORDER BY region_name;
-- Report 5: Category revenue
SELECT c.category_name,COALESCE(SUM(s.quantity*s.unit_price),0) AS revenue,COUNT(s.sale_id) AS sales_count FROM categories c LEFT JOIN products p USING(category_id) LEFT JOIN sales s USING(product_id) GROUP BY c.category_id,c.category_name ORDER BY c.category_id;
-- Report 6: Product performance
SELECT p.product_name,COUNT(s.sale_id) AS sales_count,COALESCE(SUM(s.quantity),0) AS units,COALESCE(SUM(s.quantity*s.unit_price),0) AS revenue FROM products p LEFT JOIN sales s USING(product_id) GROUP BY p.product_id,p.product_name ORDER BY p.product_id;
-- Report 7: Group threshold
SELECT COALESCE(region,'Unknown') AS region_name,SUM(quantity*unit_price) AS revenue FROM sales GROUP BY COALESCE(region,'Unknown') HAVING SUM(quantity*unit_price)>=2000 ORDER BY revenue DESC,region_name;
-- Report 8: Monthly revenue
SELECT substr(sale_date,1,7) AS sale_month,SUM(quantity*unit_price) AS revenue FROM sales GROUP BY substr(sale_date,1,7) ORDER BY sale_month;
