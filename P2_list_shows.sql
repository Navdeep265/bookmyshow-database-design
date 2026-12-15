USE bookmyshow_assignment;

-- Change these inputs to select a theatre and its local calendar date.
SET @theatre_id = 1;
SET @show_date = '2023-04-25';

-- One row per show; ordered for grouping by movie/version in the UI.
SELECT m.title AS movie_title,
       m.certificate,
       l.language_name AS language,
       f.format_name AS format,
       sc.screen_name,
       TIME_FORMAT(s.starts_at, '%h:%i %p') AS show_time
FROM shows AS s
JOIN screens AS sc ON sc.screen_id = s.screen_id
JOIN movie_versions AS mv ON mv.version_id = s.version_id
JOIN movies AS m ON m.movie_id = mv.movie_id
JOIN languages AS l ON l.language_id = mv.language_id
JOIN formats AS f ON f.format_id = mv.format_id
WHERE sc.theatre_id = @theatre_id
  AND s.starts_at >= CAST(@show_date AS DATE)
  AND s.starts_at < DATE_ADD(CAST(@show_date AS DATE), INTERVAL 1 DAY)
ORDER BY m.movie_id, mv.version_id, s.starts_at, s.show_id;
