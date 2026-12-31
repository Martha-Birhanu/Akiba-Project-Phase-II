from django.shortcuts import render
from django.contrib.admin.views.decorators import staff_member_required

from .models import Document



@staff_member_required
def unoptimized_documents(request):

    documents = Document.objects.all()[:100]

    results = []

    for document in documents:

        results.append({
            "title": document.title,
            "author": document.author.username,
            "category": (
                document.category.name
                if document.category
                else None
            ),
            "tags": [
                tag.name
                for tag in document.tags.all()
            ]
        })

    return render(
        request,
        "documents/query_comparison.html",
        {
            "documents": results,
            "mode": "Unoptimized"
        }
    )



@staff_member_required
def optimized_documents(request):

    documents = (
        Document.objects
        .select_related("author", "category")
        .prefetch_related("tags")[:100]
    )

    results = []

    for document in documents:

        results.append({
            "title": document.title,
            "author": document.author.username,
            "category": (
                document.category.name
                if document.category
                else None
            ),
            "tags": [
                tag.name
                for tag in document.tags.all()
            ]
        })

    return render(
        request,
        "documents/query_comparison.html",
        {
            "documents": results,
            "mode": "Optimized"
        }
    )
