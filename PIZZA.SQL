CREATE TABLE customers (
	customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
	customer_name TEXT NOT NULL
);

CREATE TABLE orders (
	order_id INTEGER PRIMARY KEY AUTOINCREMENT,
	customer_id INTEGER NOT NULL,
	created_at DATETIME NOT NULL,
	FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE pizzas (
	pizza_id INTEGER PRIMARY KEY AUTOINCREMENT,
	pizza_name TEXT NOT NULL,
	current_pizza_price REAL NOT NULL
);

CREATE TABLE toppings (
	topping_id INTEGER PRIMARY KEY AUTOINCREMENT,
	topping_name TEXT NOT NULL,
	current_topping_price REAL NOT NULL
);

CREATE TABLE drinks (
	drink_id INTEGER PRIMARY KEY AUTOINCREMENT,
	drink_name TEXT NOT NULL,
	current_drink_price REAL NOT NULL
);

CREATE TABLE order_pizzas (
	order_pizza_id INTEGER PRIMARY KEY AUTOINCREMENT,
	order_id INTEGER,
	pizza_id INTEGER,
	quantity INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
	order_pizza_price REAL NOT NULL CHECK (order_pizza_price >= 0),
	FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
	FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id)
);

CREATE TABLE order_pizza_toppings (
	order_pizza_id INTEGER,
	topping_id INTEGER,
	order_topping_price REAL NOT NULL CHECK (order_topping_price >= 0),
	PRIMARY KEY (order_pizza_id, topping_id),
	FOREIGN KEY (order_pizza_id) REFERENCES order_pizzas(order_pizza_id) ON DELETE CASCADE,
	FOREIGN KEY (topping_id) REFERENCES toppings(topping_id)
);

CREATE TABLE order_drinks (
	order_id INTEGER,
	drink_id INTEGER,
	quantity INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
	order_drink_price REAL NOT NULL CHECK (order_drink_price >= 0),
	PRIMARY KEY (order_id, drink_id),
	FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
	FOREIGN KEY (drink_id) REFERENCES drinks(drink_id)
);

INSERT INTO pizzas (pizza_name, current_pizza_price)
VALUES
	('Margherita', 40.00),
	('Four Cheese', 50.00),
	('Hawaiian', 60.00);
	
INSERT INTO toppings (topping_name, current_topping_price)
VALUES
	('Olives', 2.00),
	('Mushrooms', 3.00),
	('Pepperoni', 5.00);
	
INSERT INTO drinks (drink_name, current_drink_price)
VALUES
	('Cola', 15.00),
	('Sprite', 15.00),
	('Orange Juice', 15.00);
