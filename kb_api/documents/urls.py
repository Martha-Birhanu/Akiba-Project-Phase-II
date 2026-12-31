from django.urls import path
from . import views

urlpatterns = [
    path(
        "debug/unoptimized/",
        views.unoptimized_documents,
        name="unoptimized-documents"
    ),
    path(
        "debug/optimized/",
        views.optimized_documents,
        name="optimized-documents"
    ),
]