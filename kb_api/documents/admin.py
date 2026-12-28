from django.contrib import admin

# Register your models here.

from django.contrib import admin
from .models import Category, Tag, Document


@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ("name", "created_at")
    search_fields = ("name",)


@admin.register(Tag)
class TagAdmin(admin.ModelAdmin):
    search_fields = ("name",)


@admin.register(Document)
class DocumentAdmin(admin.ModelAdmin):
    list_display = ("title","author","category","is_published","views","created_at")
    list_filter = ("is_published","category","author","created_at")
    search_fields = ("title","body")
    ordering = ("-created_at",)
    prepopulated_fields = {"slug": ("title",)}
    filter_horizontal = ("tags",)
