SELECT 담당자명, 
	도시, 
    마일리지
FROM 고객
WHERE 도시 = '대전광역시';


SELECT SUM(마일리지) AS 마일리지합
FROM 고객
WHERE 도시 = '대전광역시';



/*
[예제 4-1] 고객 테이블에서 고객번호, 도시, 지역의 개수를 조회하세요.
*/
SELECT COUNT(*), COUNT(고객번호), COUNT(도시), COUNT(지역)
FROM 고객;

/*
[예제 4-2] 고객 테이블의 마일리지 컬럼에 대하여 마일리지 합과 평균 마일리지, 
		최소 마일리지와 최대 마일리지를 조회하세요
*/
SELECT SUM(마일리지), AVG(마일리지), MIN(마일리지), MAX(마일리지)
FROM 고객;


/*
 [예제 4-3] 고객 테이블에서 ‘서울특별시’ 고객에 대해 마일리지합, 평균마일리지, 
			최소마일리지, 최대마일리지를 조회하세요.
*/
SELECT SUM(마일리지), AVG(마일리지), MIN(마일리지), MAX(마일리지)
FROM 고객
WHERE 도시 = '서울특별시';


/*
[예제 4-4] 고객 테이블에서 도시별 고객의 수와 해당 도시 고객들의 평균마일리지를 조회하세요
*/
SELECT 도시, 
	COUNT(*) AS 도시수, 
    AVG(마일리지) AS 평균마일리지 
FROM 고객
GROUP BY 도시;



/*
 [예제 4-5] 담당자직위별로 묶고, 같은 담당자직위에 대해서는 도시별로 묶어서 집계한 
			결과(고객수와 평균마일리지)를 보이세요. (이때 담당자직위 순, 도시 순으로 정렬하기)
            
GROUP BY절에 컬럼명 대신 SELECT절에 나열되어 있는 컬럼의 순번을 넣을 수도 있음
*/
SELECT 담당자직위, 
	도시, 
    COUNT(*) AS 고객수, 
    AVG(마일리지) AS 평균마일리지 
FROM 고객
GROUP BY 담당자직위, 도시
ORDER BY 담당자직위, 도시;




/*
 [예제 4-6] 고객 테이블에서 도시별로 그룹을 묶어서 고객수와 평균마일리지를 구하고, 
		이 중에서 고객수가 10명 이상인 레코드만 걸러내세요
        
HAVING : GROUP BY 의 결과에 대하여 추가 조건을 넣고자 한다면 HAVING을 사용 함!! 
		SELECT 에 있는 컬럼과 함수에 대한 조건만 넣을수 있음 
*/
SELECT 도시, COUNT(*) AS 고객수, AVG(마일리지) AS 평균마일리지
FROM 고객
GROUP BY 도시
HAVING COUNT(*) >= 10;




/*
 [예제 4-7] 고객번호가 ‘T’로 시작하는 고객에 대해 도시별로 묶어서 고객의 마일리지 합을 구하시오. 
		이때 마일리지 합이 1,000점 이상인 레코드만 보이세요.
*/
SELECT 도시, SUM(마일리지)
FROM 고객
WHERE 고객번호 LIKE 'T%'
GROUP BY 도시
HAVING SUM(마일리지) >= 1000;


/*
[예제 4-8] 지역이 NULL인 고객에 대해 도시별로 고객수와 평균마일리지를 보이세요. 
		이때 맨 마지막 행에 전체 고객수와 전체 고객에 대한 평균마일리지도 함께 볼 수 있도록 작성하세요.
        
WITH ROLLUP : 그룹별 소계와 전체 총계를 한번에 확인하고 싶을 때 사용!! 
			  GROUP BY 절 다음에 WHITH ROLLUP을 사용하면 그룹별 소계와 전체 합계를 같이 나타낼 수 있음 
*/
SELECT 도시, COUNT(*) AS 고객수, AVG(마일리지) AS 평균마일리지
FROM 고객
WHERE 지역 IS NULL
GROUP BY 도시 WITH ROLLUP;


/*
 [예제 4-8-2] 지역이 NULL인 고객에 대해 도시별로 고객수와 평균마일리지를 보이세요. 
		이때 맨 마지막 행에 전체 고객수와 전체 고객에 대한 평균마일리지도 함께 볼 수 있도록 작성하세요.
*/
SELECT IFNULL(도시, '총계') AS 도시, COUNT(*) AS 고객수, AVG(마일리지) AS 평균마일리지
FROM 고객
WHERE 지역 IS NULL
GROUP BY 도시 WITH ROLLUP;


/*
 [예제 4-9] 담당자직위에 ‘마케팅’이 들어가 있는 고객에 대해 고객(담당자직위, 도시)별 고객수를 보이세요. 
		담당자직위별 고객수와 전체 고객수도 함께 볼 수 있도록 조회하세요.
*/
SELECT IFNULL(담당자직위, "총계") AS 담당자직위, 도시, COUNT(*) AS 고객수
FROM 고객
WHERE 담당자직위 LIKE '%마케팅%'
GROUP BY 담당자직위, 도시   WITH ROLLUP;


/*
[예제 4-9-2] 담당자직위에 ‘마케팅’이 들어가 있는 고객에 대해 고객(담당자직위, 도시)별 고객수를 보이세요. 
			담당자직위별 고객수와 전체 고객수도 함께 볼 수 있도록 조회하세요.                    
*/
SELECT 담당자직위, 도시, COUNT(*) AS 고객수
FROM 고객
WHERE 담당자직위 LIKE '%마케팅%'
GROUP BY 담당자직위, 도시 WITH ROLLUP;


/*
[예제 4-10] 담당자직위가 ‘대표 이사’인 고객에 대하여 지역별로 묶어서 고객수를 보이고, 
			전체 고객수도 함께 보이세요.
            
GROUPING() : WITH ROLLUP의 결과로 나온 NULL에 대해서는 1을 반환하고, 그렇지 않은 NULL에 대해서는 0을 반환함
*/
SELECT 지역, COUNT(*) AS 고객수
FROM 고객
WHERE 담당자직위 = '대표 이사'
GROUP BY 지역 WITH ROLLUP;


/*
[예제 4-10-2] 담당자직위가 ‘대표 이사’인 고객에 대하여 지역별로 묶어서 고객수를 보이고, 전체 고객수도 
		함께 보이세요
        
의미가 서로 다른 두 NULL을 어떻게 구별할 수 있을까?
*/
SELECT 지역, COUNT(*) AS 고객수, GROUPING(지역) AS 구분
FROM 고객
WHERE 담당자직위 = '대표 이사'
GROUP BY 지역 WITH ROLLUP;


/*
[예제 4-11] GROUP_CONCAT( )을 사용하여 사원 테이블에 들어있는 이름을 한 행에 나열하세요. 
GROUP_CONCAT() :  각 행에 있는 값을 결합!! 
*/
SELECT GROUP_CONCAT(이름)
FROM 사원;



/*
[예제 4-12] 고객 테이블에 들어있는 지역을 한 행에 나열하되 중복되는 지역은 한 번씩만 보이세요.
DISTINCT 중복 제거 
*/
SELECT GROUP_CONCAT(DISTINCT 지역)
FROM 고객;


/*
[예제 4-13] 고객 테이블에서 도시별로 고객회사명을 나열하세요
*/
SELECT 도시, GROUP_CONCAT(고객회사명) AS 고객회사명목록
FROM 고객
GROUP BY 도시


