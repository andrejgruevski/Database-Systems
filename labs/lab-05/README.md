Онлајн продавница продава производи кои припаѓаат на различни категории. За секој производ се чуваат информации за неговиот единствен идентификатор, име, цена, количина на залиха и статус.
 
За секој купувач се чуваат неговиот единствен идентификатор, целосното име, адресата за е-пошта, градот на живеење и датумот на регистрација.
 
Секој купувач може да направи повеќе нарачки, а секоја нарачка може да содржи повеќе различни производи. Истиот производ може да се појави во повеќе нарачки, со различна количина и попуст. За секој нарачан производ се чува и единечната цена во моментот на нарачувањето.
 
Нарачките се доставуваат од доставувачи кои се вработени во компании за достава. За една нарачка може да има повеќе обиди за достава, но само еден обид може да биде успешен. Редниот број на обидот е единствен само во рамките на соодветната нарачка.
 
Купувачите можат да оставаат рецензии за производите. За секоја рецензија се чуваат датумот, оценката и коментарот.

![ER Diagram](Online Store Chen ER Diagram.png)

Релационата база е дефинирана преку следните релации:

CATEGORY (category_id, name, description)

PRODUCT (product_id, category_id*, name, price, stock, status)

CUSTOMER (customer_id, full_name, email, city, registration_date)

ORDERS (order_id, customer_id*, order_date, status, payment_method)

ORDER_ITEM (order_id*, product_id*, quantity, unit_price, discount)

DELIVERY_COMPANY (company_id, name, city)

COURIER (courier_id, company_id*, full_name, experience_years)

DELIVERY (order_id*, attempt_no, courier_id*, delivery_date, delivery_status, delivery_price)

REVIEW (customer_id*, product_id*, review_date, rating, comment)

Дополнителни информации:
 
Дозволени вредности на Product.status се AVAILABLE,OUT_OF_STOCK,DISCONTINUED
Review.rating е од 1 до 5
Дозволени вредности на Orders.status се PENDING,CONFIRMED,SHIPPED,COMPLETED,CANCELLED
