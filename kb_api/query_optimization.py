from django.db import connection

from django.test.utils import CaptureQueriesContext

from documents.models import Document


#unoptimized version
def unoptimized_query():
    documents = Document.objects.all()[:100]

    results=[]

    for document in documents:

        author = document.author.username

        category = (
            document.category.name
            if document.category
            else None
        )

        tags = [
            tag.name
            for tag in document.tags.all()
        ]

        results.append({
            "title": document.title,
            "author": author,
            "category": category,
            "tags": tags
        })

    return results




#optimized version
def optimized_query():
    documents = (
        Document.objects
        .select_related("author", "category")
        .prefetch_related("tags")[:100]
    )
    results = []
    for document in documents:

        author = document.author.username

        category = (
            document.category.name
            if document.category
            else None
        )

        tags = [
            tag.name
            for tag in document.tags.all()
        ]

        results.append({
            "title": document.title,
            "author": author,
            "category": category,
            "tags": tags
        })

    return results


with CaptureQueriesContext(connection) as unoptimized_context:
    unoptimized_results = unoptimized_query()

with CaptureQueriesContext(connection) as optimized_context:
    optimized_results = optimized_query()


unoptimized_count = len(unoptimized_context)
optimized_count = len(optimized_context)


print("Documents processed:", len(unoptimized_results))

print("Without optimization:", unoptimized_count)

print("With optimization:", optimized_count)

print("Queries saved:", unoptimized_count - optimized_count)

print(
    "Results match:",
    unoptimized_results == optimized_results
)