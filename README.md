# Task 4: SQL for Data Analysis

## Objective
The goal of this task is to practice **SQL data manipulation and analysis** using a sample dataset modeled after the [Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).  
The dataset simulates real-world e-commerce transactions, allowing practice with queries involving filtering, aggregations, joins, subqueries, views, and indexing.

---

## Dataset Structure

The database contains the following tables:

1. **customers**  
   - `customer_id` — unique customer reference  
   - `customer_unique_id` — permanent unique ID for the customer  
   - `customer_zip_code_prefix` — ZIP code prefix  
   - `customer_city` — city name  
   - `customer_state` — state code  

2. **orders**  
   - `order_id` — unique order reference  
   - `customer_id` — reference to the customer who placed the order  
   - `order_status` — order status (`delivered`, `shipped`, etc.)  
   - Date columns for purchase, approval, shipping, delivery, and estimated delivery  

3. **order_items**  
   - `order_id` — linked order reference  
   - `order_item_id` — item number in the order  
   - `product_id` — linked product reference  
   - `seller_id` — linked seller reference  
   - `shipping_limit_date` — deadline for shipping  
   - `price` — item price  
   - `freight_value` — freight cost  

4. **order_payments**  
   - `order_id` — linked order reference  
   - `payment_sequential` — sequence of payment attempts  
   - `payment_type` — type of payment (`credit_card`, `boleto`, etc.)  
   - `payment_installments` — number of installments  
   - `payment_value` — total payment value  

5. **products**  
   - `product_id` — unique product reference  
   - `product_category_name` — product category  
   - Product attributes (name length, description length, photos, dimensions, weight)  

6. **sellers**  
   - `seller_id` — unique seller reference  
   - `seller_zip_code_prefix` — ZIP code prefix  
   - `seller_city` — city name  
   - `seller_state` — state code  

7. **order_reviews**  
   - `review_id` — unique review reference  
   - `order_id` — linked order reference  
   - `review_score` — rating from 1 to 5  
   - `review_comment_title` — short title for review  
   - `review_comment_message` — review content  
   - Dates for review creation and answer  

---

## Tools Used
- **MySQL** (compatible with PostgreSQL / SQLite)
- SQL queries executed via **MySQL Workbench** 

---

## Queries Implemented
1. **Basic Filtering**: Retrieve delivered orders sorted by purchase date (descending).  
2. **Aggregation + HAVING**: Find customers with more than 1 order.  
3. **INNER JOIN**: Combine orders, customers, and payments.  
4. **LEFT JOIN**: Retrieve all orders with customer and payment details, even if missing payment info.  
5. **RIGHT JOIN**: Retrieve all customers with their orders/payments, even if they haven’t placed orders.  
6. **Subquery**: Find payments above average value.  
7. **View Creation**: Create `monthly_revenue` view to analyze monthly earnings.  
8. **Index Creation**: Add index on `order_purchase_timestamp` for faster filtering by date.

