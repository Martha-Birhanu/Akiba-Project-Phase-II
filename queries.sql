-- Query 1: Count documents created by each user

SELECT
    u.username,
    COUNT(d.id) AS document_count
FROM users u
LEFT JOIN documents d
    ON u.id = d.user_id
GROUP BY u.id, u.username
ORDER BY document_count DESC;

-- Query 2: Count documents in each category

SELECT
    c.name AS category_name,
    COUNT(d.id) AS document_count
FROM categories c
LEFT JOIN documents d
    ON c.id = d.category_id
GROUP BY c.id, c.name
ORDER BY document_count DESC;


-- Query 3: Most frequently used tags

SELECT
    t.name AS tag_name,
    COUNT(dt.document_id) AS usage_count
FROM tags t
LEFT JOIN document_tags dt
    ON t.id = dt.tag_id
GROUP BY t.id, t.name
ORDER BY usage_count DESC, t.name;


-- Query 4: Users who created more than three documents

SELECT
    u.username,
    COUNT(d.id) AS document_count
FROM users u
INNER JOIN documents d
    ON u.id = d.user_id
GROUP BY u.id, u.username
HAVING COUNT(d.id) > 3
ORDER BY document_count DESC;


-- Query 5: Average number of tags per document

SELECT
    ROUND(AVG(tag_count), 2) AS average_tags_per_document
FROM (
    SELECT
        d.id,
        COUNT(dt.tag_id) AS tag_count
    FROM documents d
    LEFT JOIN document_tags dt
        ON d.id = dt.document_id
    GROUP BY d.id
) AS document_tag_counts;