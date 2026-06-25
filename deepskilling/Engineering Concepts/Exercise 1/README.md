# Exercise 1: Inventory Management System

A warehouse inventory system in Java demonstrating efficient storage and retrieval.

## Project structure

```
inventory/
├── README.md          # this write-up (steps 1 & 4)
└── src/
    ├── Product.java   # the Product class
    ├── Inventory.java # storage + add/update/delete (step 3)
    └── Main.java      # demo driver
```

## How to run

```
cd inventory/src
javac *.java
java Main
```

---

## Step 1 — Understand the problem

### Why data structures and algorithms matter for large inventories

A warehouse may hold hundreds of thousands of distinct items, and the system
constantly looks items up, restocks them, and removes discontinued ones. The
*data structure* decides how the items are laid out in memory, and the
*algorithm* decides how many steps a given operation takes.

With a poor choice, every "find product P002" becomes a scan of the whole list:
the cost grows linearly with inventory size (O(n)). At 500,000 items that is
500,000 comparisons per lookup — and lookups happen on every scan, sale, and
restock. With the right structure the same lookup is effectively constant time
(O(1)), independent of how large the inventory grows. At warehouse scale that is
the difference between a responsive system and one that stalls. Good DSA choices
also keep memory predictable and let the system scale without rewrites.

### Data structures suitable for this problem

- **Array / ArrayList** — simple, cache-friendly, great for iterating over
  everything. But finding or deleting a specific product by id is O(n) because
  you must search, and deleting from the middle shifts elements.
- **HashMap (hash table)** — stores key → value pairs. Keying on the unique
  `productId` gives average **O(1)** add, lookup, update, and delete. This is the
  best fit for "find/change this specific product fast," so it is what this
  project uses.
- **TreeMap (balanced BST)** — O(log n) operations but keeps products **sorted**
  by id. Use it when you also need ordered traversal or range queries
  (e.g. "all ids between P100 and P200").
- **LinkedList** — O(1) insert/remove at a known node, but O(n) search; rarely
  ideal here on its own.

---

## Step 3 — Implementation (summary)

`Product` holds `productId`, `productName`, `quantity`, and `price`, with
validation (no empty id, no negative quantity/price) and `productId` kept
immutable since it is the key.

`Inventory` wraps a `HashMap<String, Product>` keyed on `productId` and exposes:

| Method            | Behaviour                                              |
|-------------------|--------------------------------------------------------|
| `addProduct`      | Inserts; rejects a duplicate id (returns `false`).     |
| `updateProduct`   | Updates quantity & price; `false` if id not found.     |
| `deleteProduct`   | Removes by id; `false` if id not found.                |
| `getProduct`      | Returns the product or `null`.                         |
| `getAllProducts`  | Returns all products for iteration/reporting.          |

---

## Step 4 — Analysis

### Time complexity (HashMap, keyed on productId)

| Operation | Average | Worst case | Why |
|-----------|---------|------------|-----|
| Add       | O(1)    | O(n)       | Hash the id, drop it in the right bucket. Worst case is many collisions in one bucket. |
| Update    | O(1)    | O(n)       | Hash the id to find the product, then set fields. |
| Delete    | O(1)    | O(n)       | Hash the id, remove from its bucket. |
| Lookup    | O(1)    | O(n)       | Same hash-and-fetch. |
| List all  | O(n)    | O(n)       | Must visit every entry. |

The worst case only appears when many keys collide into the same bucket. Java 8+
mitigates this by turning a heavily-loaded bucket into a balanced tree, bounding
it to O(log n).

### How to optimize these operations

- **Keep the load factor low.** A HashMap rehashes when it gets too full
  (default load factor 0.75). Pre-size it (`new HashMap<>(expectedSize)`) so you
  avoid repeated rehashing while loading a large inventory.
- **Use a good key.** `productId` strings hash well and are unique, which keeps
  collisions (and therefore the worst case) rare.
- **Add secondary indexes for other queries.** O(1) lookup only applies to the
  key. If you also search by name or category, maintain extra maps
  (e.g. `Map<String, List<Product>>` by category) so those stay fast instead of
  O(n) scans.
- **Switch structure when access patterns change.** If you frequently need
  sorted output or range queries, a `TreeMap` (O(log n), ordered) beats sorting
  the HashMap's values every time.
- **Concurrency.** In a real multi-threaded warehouse system, use
  `ConcurrentHashMap` to keep the O(1) operations safe without locking the whole
  map.
