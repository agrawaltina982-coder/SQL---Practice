"""Builds store.db from schema.sql and fills it with reproducible fake data."""
import sqlite3, random, datetime as dt

random.seed(42)
con = sqlite3.connect("store.db")
con.executescript(open("schema.sql").read())

cities = ["Nagpur", "Pune", "Mumbai", "Bengaluru", "Hyderabad", "Delhi", "Kochi", "Chennai"]
first = ["Aarav","Diya","Rohan","Isha","Kabir","Meera","Nikhil","Priya","Rahul","Sneha",
         "Tanvi","Vikram","Anaya","Arjun","Kavya","Manav","Riya","Sahil","Tara","Yash"]
last = ["Sharma","Patil","Deshmukh","Verma","Nair","Iyer","Gupta","Joshi","Reddy","Khan"]

products = [
 ("Wireless Mouse","Electronics",799),("Mechanical Keyboard","Electronics",3499),
 ("USB-C Hub","Electronics",1799),("Bluetooth Speaker","Electronics",2499),
 ("Noise Cancelling Headphones","Electronics",7999),("Webcam HD","Electronics",2199),
 ("Python Crash Course","Books",599),("SQL in 10 Minutes","Books",399),
 ("Deep Learning Basics","Books",899),("Data Science Handbook","Books",1099),
 ("Cotton T-Shirt","Clothing",499),("Denim Jeans","Clothing",1599),
 ("Hoodie","Clothing",1299),("Running Shoes","Clothing",2999),
 ("Steel Water Bottle","Home",449),("Desk Lamp","Home",899),
 ("Office Chair","Home",5999),("Notebook Pack","Home",299),
 ("Yoga Mat","Sports",699),("Dumbbell Set","Sports",2499),
 ("Badminton Racket","Sports",1199),("Football","Sports",799),
 ("Smart Watch (discontinued)","Electronics",4999),("Gift Card Holder","Home",199),
]
con.executemany("INSERT INTO products(name,category,price) VALUES (?,?,?)", products)

start = dt.date(2025, 1, 1)
customers = []
for i in range(1, 201):
    name = f"{random.choice(first)} {random.choice(last)}"
    signup = start + dt.timedelta(days=random.randint(0, 540))
    customers.append((i, name, random.choice(cities), signup.isoformat()))
con.executemany("INSERT INTO customers VALUES (?,?,?,?)", customers)

order_id = item_id = 0
active = random.sample(range(1, 201), 170)          # 30 customers never order
sellable = list(range(1, 23))                       # products 23, 24 never sell
for cid in active:
    signup = dt.date.fromisoformat(customers[cid-1][3])
    for _ in range(random.choices([1,2,3,4,6,9], [30,25,20,12,8,5])[0]):
        d = signup + dt.timedelta(days=random.randint(1, 300))
        if d > dt.date(2026, 11, 30): continue
        order_id += 1
        status = random.choices(["Delivered","Shipped","Cancelled"], [80,8,12])[0]
        con.execute("INSERT INTO orders VALUES (?,?,?,?)", (order_id, cid, d.isoformat(), status))
        for pid in random.sample(sellable, random.randint(1, 4)):
            item_id += 1
            price = products[pid-1][2]
            con.execute("INSERT INTO order_items VALUES (?,?,?,?,?)",
                        (item_id, order_id, pid, random.randint(1, 3), price))
con.commit()
print(f"customers={len(customers)} products={len(products)} orders={order_id} items={item_id}")
