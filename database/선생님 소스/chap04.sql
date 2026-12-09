/* 예제4-1 */
SELECT count(*),
	   count(고객번호),
       count(도시),
       count(지역)
FROM 고객;

/* 예제4-2 */
SELECT sum(마일리지),
	   avg(마일리지),
       min(마일리지),
       max(마일리지)
FROM 고객;

/* 예제4-3 */
SELECT sum(마일리지),
	   avg(마일리지),
       min(마일리지),
       max(마일리지)
FROM 고객
WHERE 도시 = '서울특별시';

/* 예제4-4 */
SELECT 도시,
	   count(*) AS 고객수,
       avg(마일리지) AS 평균마일리지
FROM 고객
GROUP BY 도시;

SELECT 도시,
	   count(*) AS 고객수,
       avg(마일리지) AS 평균마일리지
FROM 고객
GROUP BY 1;

/* 예제4-5 */
SELECT 담당자직위, 
       도시,
       count(*) AS 고객수,
       avg(마일리지) AS 평균마일리지
FROM 고객
GROUP BY 담당자직위, 도시
ORDER BY 담당자직위, 도시;

/* 예제4-6 */
SELECT 도시,
	   count(*) AS 고객수,
       avg(마일리지) AS 평균마일리지
FROM 고객
GROUP BY 도시
HAVING count(*) >= 10;
       
/* 예제4-7 */
SELECT 도시, sum(마일리지)
FROM 고객
WHERE 고객번호 LIKE 'T%'
GROUP BY 도시
HAVING sum(마일리지) >= 1000;

/* 예제4-8 */
SELECT 도시,
	   count(*) AS 고객수,
       avg(마일리지) AS 평균마일리지
FROM 고객
WHERE 지역 IS NULL
GROUP BY 도시
WITH ROLLUP;

SELECT ifnull(도시, '총계') AS 도시,
	   count(*) AS 고객수,
       avg(마일리지) AS 평균마일리지
FROM 고객
WHERE 지역 IS NULL
GROUP BY 도시
WITH ROLLUP;

/* 예제4-9 */
SELECT 담당자직위,
	   도시,
       count(*) AS 고객수
FROM 고객
WHERE 담당자직위 LIKE '%마케팅%'
GROUP BY 담당자직위, 도시
WITH ROLLUP;

/* 예제4-10 */
SELECT 지역,
	   count(*) AS 고객수
FROM 고객
WHERE 담당자직위 = '대표 이사'
GROUP BY 지역
WITH ROLLUP;

SELECT 지역,
	   count(*) AS 고객수,
       grouping(지역) AS 구분
FROM 고객
WHERE 담당자직위 = '대표 이사'
GROUP BY 지역
WITH ROLLUP;

/* 예제4-11 */
SELECT GROUP_CONCAT(이름)
FROM 사원;

/* 예제4-12 */
SELECT GROUP_CONCAT(DISTINCT 지역)
FROM 고객;

/* 예제4-13 */
SELECT 도시,
	   GROUP_CONCAT(고객회사명) AS 고객회사명목록
FROM 고객
GROUP BY 도시;