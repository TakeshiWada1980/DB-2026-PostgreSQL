SET search_path TO w11;

SELECT
  i.item_id,
  MAX(i.name) AS "name",
  COUNT(c.character_id) AS "holder_count"
FROM
  items AS i
  LEFT JOIN character_items AS ci ON i.item_id = ci.item_id
  LEFT JOIN characters AS c ON ci.character_id = c.character_id
GROUP BY
  i.item_id
ORDER BY
  i.item_id;