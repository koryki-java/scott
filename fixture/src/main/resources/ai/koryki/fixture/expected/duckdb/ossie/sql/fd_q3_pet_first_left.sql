WITH aggd1 (i1, k1) AS (
SELECT
  DISTINCT p.pname AS i1
, e.job AS k1
FROM
 scott.pet p
  LEFT OUTER JOIN scott.emp e ON
   p.empno = e.empno
)
, aggm1 (k1, v1) AS (
SELECT
  x.k1 AS k1
, count(x.i1) AS v1
FROM
 aggd1 x
GROUP BY
  x.k1
)
SELECT
  t.k1 AS job
, max(t.v1) AS petcount
FROM
 aggm1 t
GROUP BY
  t.k1
ORDER BY
  t.k1 ASC