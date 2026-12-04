WITH aggd1 (i1) AS (
SELECT
  DISTINCT e.empno AS i1
FROM
 scott.pet p
  LEFT OUTER JOIN scott.emp e ON
   p.empno = e.empno
  AND
   e.job = 'MANAGER'
)
, aggm1 (v1) AS (
SELECT
  count(x.i1) AS v1
FROM
 aggd1 x
)
, aggd2 (i1) AS (
SELECT
  DISTINCT p.pname AS i1
FROM
 scott.pet p
  LEFT OUTER JOIN scott.emp e ON
   p.empno = e.empno
  AND
   e.job = 'MANAGER'
)
, aggm2 (v2) AS (
SELECT
  count(x.i1) AS v2
FROM
 aggd2 x
)
, aggu (v1, v2) AS (
 SELECT
   a.v1 AS v1
 , CAST(NULL AS INTEGER) AS v2
 FROM
  aggm1 a
UNION ALL
 SELECT
   CAST(NULL AS INTEGER) AS v1
 , a.v2 AS v2
 FROM
  aggm2 a
)
SELECT
  max(t.v1) AS empcount
, max(t.v2) AS petcount
FROM
 aggu t