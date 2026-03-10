-- ============================================================
-- DW021 – Date Dimension Generator
-- Creates dbo.dim_date for a given start date and range
-- ============================================================

CREATE OR ALTER PROCEDURE dbo.p_generate_dim_date
    @startdate VARCHAR(20),
    @number_of_days INT
AS
BEGIN

    DROP TABLE IF EXISTS dbo.dim_date;

    WITH initial_dates AS (
        SELECT DATEADD(DAY, value, CONVERT(date, @startdate)) AS date
        FROM GENERATE_SERIES(0, @number_of_days - 1, 1)
    )
    SELECT 
        date,
        CAST(CONVERT(VARCHAR(8), date, 112) AS INT) AS datekey,
        DAY(date) AS day,
        MONTH(date) AS month,
        YEAR(date) AS year
    INTO dbo.dim_date
    FROM initial_dates;

END;
