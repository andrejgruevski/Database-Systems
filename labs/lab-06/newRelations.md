Релационата база е дефинирана преку следните релации:

Restaurant(restaurant_id, name, city)
Dish(dish_id, name, category, price, restaurant_id*)
Customer(customer_id, name, city)
Courier(courier_id, name, city, vehicle)
Food_Order(order_id, customer_id*, courier_id*, order_date, status)
Order_Item(order_id*, dish_id*, quantity)
Review(customer_id*, restaurant_id*, rating)

category: PIZZA, BURGER, SALAD, DESSERT или DRINK
status: DELIVERED (доставена), CANCELLED (откажана) или PENDING (на чекање)
vehicle: BIKE, SCOOTER или CAR
rating: оценка од 1 до 5
Да се напише DML израз со кој ќе се прикажат корисниците што имаат барем 2 доставени нарачки.

Колони: customer_id, name, delivered_count (број на доставени нарачки)

Подредете ги резултатите според delivered_count во опаѓачки редослед, а потоа според customer_id.