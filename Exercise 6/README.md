# Exercise 6: Library Management System

Search a library catalog for books by title using linear search and binary
search.

## Project structure

```
Exercise 6/
├── README.md
└── src/
    ├── Book.java        # bookId, title, author
    ├── BookSearch.java  # linearSearchByTitle + binarySearchByTitle
    └── Main.java        # demo driver
```

## How to run

```
cd src
javac *.java
java Main
```

---

## Step 1 — Understand search algorithms

- **Linear search** walks the collection one element at a time, comparing each
  with the target, and stops at the first match (or reports "not found" after
  the last element). It makes **no assumption about order**, so it works on any
  list, sorted or not. Cost: O(n).

- **Binary search** works only on a collection **sorted by the search key**. It
  checks the middle element: if it matches, done; if the target is smaller, it
  repeats on the left half; if larger, on the right half. Each step throws away
  half the remaining elements, so it reaches the answer in about log₂ n steps.
  Cost: O(log n).

---

## Step 2 & 3 — Implementation (summary)

`Book` holds `bookId`, `title`, and `author`.

`BookSearch` provides two static methods, both matching on **title**
(case-insensitive):

- **`linearSearchByTitle(Book[], title)`** — scans element by element; works on
  any array; returns the index or -1.
- **`binarySearchByTitle(Book[], title)`** — requires the array **sorted by
  title**; halves the range each step; returns the index or -1.

`Main` runs linear search on the unsorted catalog, then sorts a copy by title and
runs binary search, showing a hit and a miss for each.

---

## Step 4 — Analysis

### Time complexity comparison

| Aspect          | Linear search | Binary search        |
|-----------------|---------------|----------------------|
| Best case       | O(1)          | O(1)                 |
| Average case    | O(n)          | O(log n)             |
| Worst case      | O(n)          | O(log n)             |
| Data must be sorted? | No       | **Yes**              |
| Space           | O(1)          | O(1) (iterative)     |

For a catalog of 1,000,000 titles, linear search may check up to 1,000,000
entries while binary search needs only about 20 (log₂ 1,000,000 ≈ 20).

### When to use each

Use **linear search** when:

- the catalog is **small**, so the difference is negligible;
- the data is **unsorted** and you only search once (sorting first would cost
  more than a single O(n) scan, which is O(n log n));
- the data **changes constantly**, so keeping it sorted isn't worth it;
- you're searching on an attribute that **isn't** the sorted key.

Use **binary search** when:

- the catalog is **large** and searched **frequently**;
- the data is already **sorted by the search key**, or can be kept sorted, so the
  one-time O(n log n) sort is amortised over many fast O(log n) lookups — the
  typical library pattern, where the catalog is read far more often than it
  changes.

In short, the decision hinges on **data set size and order**: small or unsorted
and rarely searched → linear; large, sorted, and frequently searched → binary.
For production exact-match lookups by title or author, a **hash index** (O(1)) or
a text search engine is the real-world step beyond binary search.
