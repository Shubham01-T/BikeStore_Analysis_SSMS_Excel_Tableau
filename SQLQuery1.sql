USE BikeStores;

SELECT
    ord.order_id,
    CONCAT(cus.first_name, ' ', cus.last_name) AS Customer_Name,
    cus.city,
    cus.state,
    ord.order_date,
    SUM(oi.quantity) AS total_units,
    SUM(oi.quantity * oi.list_price) AS revenue,
    ord.order_status,
    pp.product_name,
    pc.category_name,
    strs.store_name,  -- Store name
    CONCAT(stf.first_name, ' ', stf.last_name) AS sales_rep  -- Staff's full name
FROM sales.orders ord
JOIN sales.customers cus
    ON cus.customer_id = ord.customer_id
JOIN sales.order_items oi
    ON oi.order_id = ord.order_id
JOIN production.products pp
    ON pp.product_id = oi.product_id
JOIN production.categories pc
    ON pc.category_id = pp.category_id
JOIN sales.stores strs  -- Added store info
    ON strs.store_id = ord.store_id
JOIN sales.staffs stf  -- Added staff info
    ON ord.staff_id = stf.staff_id
GROUP BY
    ord.order_id,
    cus.first_name,
    cus.last_name,
    cus.city,
    cus.state,
    ord.order_date,
    ord.order_status,
    pp.product_name,
    pc.category_name,
    strs.store_name,
    stf.first_name,
    stf.last_name;
