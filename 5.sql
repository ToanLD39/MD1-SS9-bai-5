CREATE OR REPLACE FUNCTION calculate_total_sales(start_date DATE, end_date DATE, OUT total NUMERIC)
RETURNS NUMERIC AS $$
BEGIN
    SELECT SUM(amount) INTO total
    FROM Sales
    WHERE sale_date BETWEEN start_date AND end_date;
END;
$$ LANGUAGE plpgsql;

SELECT calculate_total_sales('2024-01-01', '2024-12-31');
