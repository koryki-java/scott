WITH aggd1 (i1, k1) AS (
SELECT
  DISTINCT e.empno AS i1
, p.species AS k1
FROM
 scott.emp e
  CROSS JOIN scott.pet p
)
, aggm1 (k1, v1) AS (
SELECT
  x.k1 AS k1
, COUNT(*) AS v1
FROM
 aggd1 x
GROUP BY
  x.k1
)
SELECT
  t.k1 AS species
, max(t.v1) AS empcount
FROM
 aggm1 t
GROUP BY
  t.k1
ORDER BY
  t.k1 ASC