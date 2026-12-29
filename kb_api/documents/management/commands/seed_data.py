import random

from django.conf import settings
from django.contrib.auth import get_user_model
from django.core.management.base import BaseCommand
from django.db import transaction
from django.utils.text import slugify

from documents.models import Category, Tag, Document


class Command(BaseCommand):
    help = "Seed the database with sample data"

    @transaction.atomic
    def handle(self, *args, **options):

        self.stdout.write("Starting database seeding")

       
        #  CREATE CATEGORIES
       

        category_data = [
            ("Programming", "Programming tutorials and guides"),
            ("Databases", "Database design and management"),
            ("Web Development", "Web development tutorials"),
            ("Cybersecurity", "Security concepts and best practices"),
            ("Software Engineering", "Software development principles"),
        ]

        categories = []

        for name, description in category_data:
            category, created = Category.objects.get_or_create(
                name=name,
                defaults={"description": description},
            )

            categories.append(category)

        self.stdout.write(
            f"Categories available: {len(categories)}"
        )

       
        #  CREATE TAGS
       

        tag_names = [
            "Python",
            "Django",
            "PostgreSQL",
            "REST API",
            "Authentication",
            "Database Design",
            "Testing",
            "Security",
            "Git",
            "Backend Development",
        ]

        tags = []

        for name in tag_names:
            tag, created = Tag.objects.get_or_create(
                name=name
            )

            tags.append(tag)

        self.stdout.write(
            f"Tags available: {len(tags)}"
        )

       
        #  CREATE AUTHORS
       

        User = get_user_model()

        author_names = [
            "martha",
            "abebe",
            "sara",
            "john",
            "hana",
        ]

        authors = []

        for username in author_names:

            user, created = User.objects.get_or_create(
                username=username,
                defaults={
                    "email": f"{username}@example.com"
                },
            )

            if created:
                user.set_unusable_password()
                user.save(update_fields=["password"])

            authors.append(user)

        self.stdout.write(
            f"Authors available: {len(authors)}"
        )

       
       # DOCUMENT TOPICS
        
        topics = [
            "Python Variables",
            "Python Functions",
            "Object-Oriented Programming",
            "Django Models",
            "Django Views",
            "Django REST Framework",
            "PostgreSQL Basics",
            "SQL Joins",
            "Database Normalization",
            "API Authentication",
            "Password Security",
            "Web Application Security",
            "Git Version Control",
            "Software Testing",
            "Backend Architecture",
            "REST API Design",
            "Django ORM",
            "Database Indexing",
            "Unit Testing",
            "API Development",
        ]

        
        # CREATE 1000 DOCUMENTS
       

        created_count = 0

        for i in range(1, 1001):

            topic = topics[(i - 1) % len(topics)]

            title = f"{topic} - Guide {i}"

            slug = slugify(title)

            body = (
                f"This knowledge base article explains {topic}. "
                f"It introduces important concepts, practical "
                f"examples, and recommended development practices. "
                f"The article is designed to help developers "
                f"understand and apply {topic} in real projects."
            )

            author = random.choice(authors)

            category = random.choice(categories)

            is_published = random.choice([True, False])

            views = random.randint(0, 500)

            document, created = Document.objects.get_or_create(
                slug=slug,
                defaults={
                    "title": title,
                    "body": body,
                    "author": author,
                    "category": category,
                    "is_published": is_published,
                    "views": views,
                },
            )

            if created:
                created_count += 1

                selected_tags = random.sample(
                    tags,
                    k=random.randint(1, 3)
                )

                document.tags.add(*selected_tags)

    

        self.stdout.write(
            self.style.SUCCESS(
                "Database seeding completed successfully!"
            )
        )

        self.stdout.write(
            f"New documents created: {created_count}"
        )

        self.stdout.write(
            f"Total documents: {Document.objects.count()}"
        )

        self.stdout.write(
            f"Total categories: {Category.objects.count()}"
        )

        self.stdout.write(
            f"Total tags: {Tag.objects.count()}"
        )

        self.stdout.write(
            f"Total authors: {len(authors)}"
        )