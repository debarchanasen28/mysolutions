# Exercise 5: Task Management System

Tasks managed with a hand-built **singly linked list** supporting add, search,
traverse, and delete.

## Project structure

```
Exercise 5/
├── README.md
└── src/
    ├── Task.java            # taskId, taskName, status
    ├── TaskLinkedList.java  # singly linked list: add / searchById / traverse / deleteById
    └── Main.java            # demo driver
```

## How to run

```
cd src
javac *.java
java Main
```

---

## Step 1 — Understand linked lists

A linked list stores elements in **nodes** scattered across memory, each holding
its data plus a reference (link) to the next node. Unlike an array, the elements
are **not contiguous** — you follow links instead of computing addresses.

- **Singly Linked List** — each node has data and **one** link, to the *next*
  node. The list keeps a `head` reference. You can only traverse **forward**.
  Minimal memory (one pointer per node), but you cannot step backward and
  deleting a node requires knowing its predecessor. This is what this exercise
  implements.

- **Doubly Linked List** — each node has data plus **two** links: to the *next*
  and the *previous* node. Allows traversal in **both directions** and O(1)
  deletion when you already hold the node (no need to hunt for the predecessor).
  The cost is an extra pointer per node and slightly more bookkeeping on every
  insert/delete. Often a `tail` reference is also kept for O(1) append.

(Related variant: a **circular** linked list links the last node back to the
first, useful for round-robin style cycling.)

---

## Step 2 & 3 — Implementation (summary)

`Task` holds `taskId`, `taskName`, and `status`.

`TaskLinkedList` keeps a private `head` node and a `size`. Each `Node` wraps one
`Task` and a `next` link:

| Method       | Behaviour                                                       |
|--------------|----------------------------------------------------------------|
| `addTask`    | Appends a new node at the tail (walks the list to find it).     |
| `searchById` | Follows links from the head; returns the `Task` or `null`.      |
| `traverse`   | Walks head → tail, printing each task.                          |
| `deleteById` | Finds the node, relinks its predecessor past it; handles the head specially. |

---

## Step 4 — Analysis

### Time complexity per operation

| Operation | Complexity | Notes |
|-----------|------------|-------|
| Add at head | O(1)     | Point new node at old head — no traversal. |
| Add at tail | O(n)     | Must walk to the end (O(1) if a `tail` pointer is kept). |
| Search    | O(n)       | Follow links until the id matches. |
| Traverse  | O(n)       | Visit every node once. |
| Delete (by id) | O(n)  | O(n) to find the node; the relink itself is O(1). |
| Access by position | O(n) | No index arithmetic — must walk the links. |

> This implementation appends at the tail (O(n)); switching to head-insertion, or
> caching a `tail` reference, makes adds O(1).

### Advantages of linked lists over arrays for dynamic data

- **Dynamic size.** Nodes are allocated on demand, so the list grows and shrinks
  freely with no fixed capacity and no "array full" condition or costly resize
  /copy that a plain array needs.
- **Cheap insert/delete without shifting.** Adding or removing a node is just a
  couple of pointer updates (O(1) once you're at the spot). An array must shift
  all following elements (O(n)) to stay contiguous.
- **No wasted pre-allocated space.** Memory is used exactly for the nodes that
  exist, instead of guessing a capacity up front.
- **Efficient at the ends** (especially with head insertion or a doubly linked
  list with a tail), which suits queue/stack-like task workflows.

**Trade-offs to remember:** linked lists give up O(1) random access (lookup is
O(n)), use extra memory for the pointers, and have poorer cache locality because
nodes aren't contiguous. So prefer linked lists when the data is **highly
dynamic** with frequent insertions/deletions; prefer arrays when you need fast
**index-based access** and tight, cache-friendly storage.
