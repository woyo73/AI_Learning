/* 예제 6-1 */
SELECT max(마일리지)
FROM 고객; -- 128790

SELECT 고객번호,
		고객회사명,
        담당자명,
        마일리지
FROM 고객
WHERE 마일리지 = 128790;

SELECT 고객번호,
		고객회사명,
        담당자명,
        마일리지
FROM 고객
WHERE 마일리지 = (SELECT max(마일리지)
				  FROM 고객);
                  
                  
/* 예제 6-2 */
--  join 이용
SELECT 고객회사명, 담당자명
FROM 고객 INNER JOIN 주문
  ON 고객.고객번호 = 주문.고객번호
WHERE 주문번호 = 'H0250';

SELECT 고객회사명, 담당자명
FROM 고객
WHERE 고객번호 = (SELECT 고객번호
				  FROM 주문
                  WHERE 주문번호 = 'H0250');


/* 예제 6-3 */
SELECT 담당자명,
		고객회사명,
        마일리지
FROM 고객
WHERE 마일리지 > (SELECT min(마일리지)
				  FROM 고객
                  WHERE 도시 = '부산광역시');

/* 예제 6-4 */
SELECT count(*) AS 주문건수
FROM 주문
WHERE 고객번호 IN (SELECT 고객번호
                  FROM 고객
                  WHERE 도시 = '부산광역시'); -- 'LIDBO', 'LLIWE', ...
                  
/* 예제 6-5 */
SELECT 담당자명,
		고객회사명,
        마일리지
FROM 고객
WHERE 마일리지 > ANY (SELECT 마일리지
					  FROM 고객
                      WHERE 도시 = '부산광역시');
                      
/* 예제 6-6 */
SELECT 담당자명,
		고객회사명,
        마일리지
FROM 고객
WHERE 마일리지 > ALL (SELECT avg(마일리지)
					  FROM 고객
                      GROUP BY 지역);

/* 예제 6-7 */
SELECT 고객번호,
		고객회사명
FROM 고객
WHERE EXISTS (SELECT * 
			  FROM 주문
              WHERE 고객번호 = 고객.고객번호);

-- in 연산자
SELECT 고객번호,
		고객회사명
FROM 고객
WHERE 고객번호 IN (SELECT DISTINCT 고객번호
                   FROM 주문);
                   
-- join 사용
SELECT DISTINCT 고객.고객번호, 
			고객회사명
FROM 고객 INNER JOIN 주문
  ON 고객.고객번호 = 주문.고객번호;

/* 예제 6-8 */
SELECT 도시,
		avg(마일리지) AS 평균마일리지
FROM 고객
GROUP BY 도시
HAVING avg(마일리지) > (SELECT avg(마일리지)
						FROM 고객);

/* 예제 6-9 */
SELECT 담당자명,
		고객회사명,
        마일리지,
        고객.도시,
        도시_평균마일리지,
        도시_평균마일리지 - 마일리지 AS 차이
FROM 고객, 
	 (SELECT 도시, 
			 avg(마일리지) AS 도시_평균마일리지
	  FROM 고객
      GROUP BY 도시) AS 도시별요약
WHERE 고객.도시 = 도시별요약.도시;

/* 예제 6-10 */
SELECT 고객번호,
		담당자명,
		(SELECT max(주문일)
         FROM 주문
         WHERE 주문.고객번호 = 고객.고객번호
         ) AS 최종주문일
FROM 고객;

/* 예제 6-11 */
WITH 도시별요약 AS 
	(SELECT 도시, 
			 avg(마일리지) AS 도시_평균마일리지
	  FROM 고객
      GROUP BY 도시)
      
SELECT 담당자명,
		고객회사명,
        마일리지,
        고객.도시,
        도시_평균마일리지,
        도시_평균마일리지 - 마일리지 AS 차이
FROM 고객, 도시별요약
WHERE 고객.도시 = 도시별요약.도시;

/* 예제 6-12 */
SELECT 사원번호,
		이름,
        상사번호,
        (SELECT 이름
        FROM 사원 AS 상사
        WHERE 상사.사원번호 = 사원.상사번호
        ) AS 상사이름
FROM 사원;

/* 예제 6-13 */
SELECT 도시,
		담당자명,
        고객회사명,
        마일리지
FROM 고객
WHERE (도시, 마일리지) IN (SELECT 도시, max(마일리지)
							FROM 고객
							GROUP BY 도시);      

