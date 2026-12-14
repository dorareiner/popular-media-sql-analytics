-- 1. Compare movies vs. TV shows (rated items only)
SELECT
    t.type_name AS media_type,
    COUNT(*) AS total_count,
    ROUND(AVG(i.vote_average)::numeric, 2) AS avg_rating,
    ROUND(AVG(i.popularity)::numeric, 2) AS avg_popularity
FROM media_items i
JOIN media_types t ON i.type_id = t.type_id
WHERE i.vote_count > 0
GROUP BY t.type_name;

-- 2. Top 10 highest-rated titles with at least 500 votes
SELECT
    i.title,
    t.type_name,
    i.release_year,
    i.genres,
    i.vote_average,
    i.vote_count
FROM media_items i
JOIN media_types t ON i.type_id = t.type_id
WHERE i.vote_count >= 500
ORDER BY i.vote_average DESC, i.vote_count DESC
LIMIT 10;

-- 3. Most common original languages and their average ratings
SELECT
    original_language,
    COUNT(*) AS title_count,
    ROUND(AVG(vote_average)::numeric, 2) AS avg_rating
FROM media_items
WHERE original_language IS NOT NULL
  AND vote_count > 0
GROUP BY original_language
HAVING COUNT(*) >= 5
ORDER BY title_count DESC;

-- 4. Top 5 most popular genres (splitting comma-separated genres)
SELECT
    TRIM(UNNEST(STRING_TO_ARRAY(genres, ','))) AS genre,
    COUNT(*) AS title_count,
    ROUND(AVG(vote_average)::numeric, 2) AS avg_rating
FROM media_items
WHERE genres IS NOT NULL
  AND vote_count > 0
GROUP BY genre
ORDER BY title_count DESC
LIMIT 5;

-- 5. Release trends by decade/year (last 10 years)
SELECT
    release_year,
    COUNT(*) AS total_releases,
    ROUND(AVG(popularity)::numeric, 2) AS avg_popularity
FROM media_items
WHERE release_year >= EXTRACT(YEAR FROM CURRENT_DATE) - 10
GROUP BY release_year
ORDER BY release_year DESC;

