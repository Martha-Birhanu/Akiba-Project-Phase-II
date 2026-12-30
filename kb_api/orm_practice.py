from django.db.models import Q, F, Count, Avg
from documents.models import Document, Category

all_documents =Document.objects.all()

published_documents = Document.objects.filter(is_published=True)

unpublished_documents = Document.objects.filter(is_published=False)

django_documents = Document.objects.filter(
    title__icontains="Django"
)

latest_documents = Document.objects.order_by("-created_at")[:10]

popular_documents = Document.objects.filter(views__gt=100)


category_documents = Document.objects.filter(
    category__name="Programming"
)
zero_view_documents = Document.objects.filter(views=0)


published_count = Document.objects.filter(
    is_published=True
).count()

categories_with_many_documents = Category.objects.annotate(
    document_count=Count("documents")
).filter(
    document_count__gt=5
)


search_documents = Document.objects.filter(
    Q(title__icontains="Django") |
    Q(body__icontains="Django")
)


Document.objects.filter(id=1).update(
    views=F("views") + 1
)


document_statistics = Document.objects.aggregate(
    total_documents=Count("id"),
    average_views=Avg("views")
)


category_document_counts = Category.objects.annotate(
    document_count=Count("documents")
)



print("Total documents:", all_documents.count())
print("Published documents:", published_documents.count())
print("Unpublished documents:", unpublished_documents.count())
print("Documents containing Django:", django_documents.count())
print("Latest documents:", list(latest_documents.values_list("title", flat=True)))
print("Documents with more than 100 views:", popular_documents.count())
print("Programming documents:", category_documents.count())
print("Documents with zero views:", zero_view_documents.count())
print("Published count:", published_count)

print("\nCategories with more than 5 documents:")
for category in categories_with_many_documents:
    print(category.name, getattr(category, "document_count"))

print("\nDocuments matching Django search:", search_documents.count())
print("\nDocument statistics:", document_statistics)

print("\nDocument count per category:")
for category in category_document_counts:
     print(category.name, getattr(category, "document_count"))