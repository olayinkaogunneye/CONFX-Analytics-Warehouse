-- ============================================================
-- DW020 – Ticket Sales Conformed
-- Combines ticket sales with offers and conference metadata
-- ============================================================

SELECT 
    sales.CRM_Customer_ID AS em_customer_id,
    offers.conference_id,
    sales.offer_id,
    sales.tickets_purchased,
    sales.tickets_purchased * offers.office_price_per_ticket AS total_transaction_cost,
    offers.office_price_per_ticket,
    sales.OrderDate AS order_date
INTO dbo.ticket_sales
FROM dbo.em_ticket_sales sales
JOIN dbo.em_offers offers
    ON sales.offer_id = offers.offer_id;