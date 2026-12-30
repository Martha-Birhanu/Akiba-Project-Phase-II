## Objective
Identify and resolve the N+1 query problem in Django ORM.

## Implementation
The experiment retrieved 100 documents and accessed their
related authors, categories, and tags.

The unoptimized implementation accessed related objects
without query optimization.

The optimized implementation used:
- select_related() for author and category.
- prefetch_related() for tags.


| Without optimization | 301 |
| With optimization | 2 |

Queries saved: 299

Results match: True


The unoptimized implementation executed repeated SQL queries
when accessing related authors, categories, and tags.

Using select_related() allowed Django to retrieve foreign-key
relationships through SQL joins.

Using prefetch_related() allowed Django to retrieve related
tags efficiently.

The optimization reduced the number of database queries
without changing the returned results.
