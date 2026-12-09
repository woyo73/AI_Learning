/*
 [예제 7-1] 부서 테이블에 다음 레코드를 삽입하세요.
• 부서번호: A5, 부서명: 마케팅부

INSERT - 테이블에 새로운 행을 삽입하는 경우에 사용함
*/
-- INSERT INTO 부서 
SELECT * 
FROM 부서;

INSERT INTO 부서
VALUES('A5', '마케팅부');

SELECT * 
FROM 부서;



/*
[예제 7-2] 제품 테이블에 다음 레코드를 추가하세요.
• 제품번호: 91, 제품명: 연어피클소스, 단가: 5000, 재고: 40
*/
SELECT * 
FROM 제품;

INSERT INTO 제품
VALUES(91, '연어피클소스', NULL, 5000, 40);

SELECT * 
FROM 제품;


/*
 [예제 7-3] 제품 테이블에 다음 레코드를 추가하세요.
• 제품번호: 90, 제품명: 연어핫소스, 단가: 4000, 재고: 50
*/
SELECT * 
FROM 제품;

INSERT INTO 제품 (제품번호, 제품명, 단가, 재고)
VALUES(90, '연어핫소스', 4000, 50);


/*
 [예제 7-4] 사원 테이블에 한 문장으로 세 명의 레코드를 추가하세요.
• 사원번호: E20, 이름: 김사과, 직위: 수습사원, 성별: 남, 입사일: 현재 날짜
• 사원번호: E21, 이름: 박바나나, 직위: 수습사원, 성별: 여, 입사일: 현재 날짜
• 사원번호: E22, 이름: 정오렌지, 직위: 수습사원, 성별: 여, 입사일: 현재 날짜
*/
SELECT * 
FROM 사원;

INSERT INTO 사원 (사원번호, 이름, 직위, 성별, 입사일)
VALUES
	('E20', '김사과', '수습사원', '남', CURDATE()),
    ('E21', '박바나나', '수습사원', '여', CURDATE()),
    ('E22', '정오렌지', '수습사원', '여', CURDATE());
    

/* 
[예제 7-5] 사원번호가 ‘E20’인 사원의 데이터를 다음과 같이 수정하세요.
• (사원번호: E20, 이름: 김사과) → (사원번호: E20, 이름: 김레몬)

UPDATE : 기존 행에 있는 데이터 값을 변경할 때 사용함
*/
SELECT * 
FROM 사원;

UPDATE 사원
SET 사원번호 = 'E20', 이름 = '김레몬'
WHERE 사원.사원번호 = 'E20';



/*
 [예제 7-6] 제품번호가 91인 제품에 대하여 포장 단위를 추가하세요.
• (제품번호: 91, 포장단위: NULL) → (제품번호: 91, 포장단위: 200 ml bottles)
*/
SELECT * 
FROM 제품;

UPDATE 제품
SET 제품.제품번호 = 91, 제품.포장단위 = '200 ml bottles'
WHERE 제품.제품번호 = 91;


/*
[예제 7-7] 제품번호가 91인 제품에 대하여 단가를 10% 인상하고, 재고에서 10을 뺀 값으로 변경하세요.
*/
SELECT * 
FROM 제품;

UPDATE 제품 
SET 제품.단가 = 제품.단가 + (제품.단가 * 0.1), 제품.재고 = 제품.재고 - 10
WHERE 제품.제품번호 = 91;


/*
[예제 7-8] 제품 테이블에서 제품번호가 91인 레코드를 삭제하세요
DELETE : 기존에 있는 행을 삭제 할 때 사용
*/
SELECT * 
FROM 제품;

DELETE FROM 제품
WHERE 제품.제품번호 = 91;


/*
[예제 7-9] 사원 테이블에서 입사일이 가장 늦은 사원 3명의 레코드를 삭제하세요.
 • [예제 7-4]에서 추가한 ‘김레몬’, ‘박바나나’, ‘정오렌지’가 삭제된 것을 확인하는 쿼리
*/

SELECT * 
FROM 사원;

DELETE FROM 사원
ORDER BY 입사일 DESC, 사원번호 DESC			-- 입사일로 내림차순 후 사원번호로 다시 내림차순 
LIMIT 3;									-- 3개만 

SELECT 사원번호, 이름
FROM 사원
WHERE 사원번호 IN ('E20', 'E21', 'E22');
 


/*
 [예제 7-10] 91번 제품이 없다면 레코드를 추가하고, 이미 존재한다면 값을 변경하세요.
• 제품번호: 91, 제품명: 연어피클핫소스, 단가: 6000, 재고: 50

INSERT ON DUPLICATE KEY UPDATE : 레코드가 없다면 새롭게 추가하고, 이미 있다면 데이터를 변경하는 경우에 사용!!
*/
SELECT * 
FROM 제품;

INSERT INTO 제품(제품번호,제품명,단가,재고)
VALUES(91, '연어피클핫소스', 6000, 50)
ON DUPLICATE KEY UPDATE
제품번호 = 91, 제품명 = '연어피클핫소스', 단가 = 6000, 재고 = 재고+1;



/*
[예제 7-11] 고객주문요약 테이블을 만들고, 레코드를 추가하세요.
• 테이블 생성에 관한 내용은 8장에서 다룸

INSERT INTO SELECT - SELECT 문의 결과를 다른 테이블에 삽입하려 한다면 
					 INSERT 문에서 VALUES 대신 SELECT 문장을 넣으면 된다. 
*/
CREATE TABLE 고객주문요약 (
    고객번호 CHAR(5) PRIMARY KEY,
    고객회사명 VARCHAR(50),
    주문건수 INT,
    최종주문일 DATE
);

INSERT INTO 고객주문요약 (고객번호, 고객회사명, 주문건수, 최종주문일)
SELECT 고객.고객번호, 
		고객.고객회사명,
        COUNT(*) AS 주문건수, 
        MAX(주문.주문일) AS 최종주문일
FROM 고객
INNER JOIN 주문 ON 주문.고객번호 = 고객.고객번호
GROUP BY 고객.고객번호, 고객.고객회사명;

SELECT * 
FROM 고객주문요약;



/*
[예제 7-12] 제품번호가 91인 제품의 단가를 ‘소스’ 제품들의 평균 단가로 변경하세요.
UPDATE SELECT : UPDATE문에서 서브쿼리를 사용할 수도 있음
*/
SELECT * 
FROM 제품
WHERE 제품.제품명 LIKE '%소스%';


UPDATE 제품
SET 단가 = 
(
	SELECT 소스평균.평균단가
    FROM 
    (
		SELECT AVG(제품.단가) AS 평균단가
        FROM 제품
        WHERE 제품.제품명 LIKE '%소스%'
    ) AS 소스평균
)
WHERE 제품.제품번호 = 91;


SELECT * 
FROM 제품;
 

/* 
[예제 7-13] 한 번이라도 주문한 적이 있는 고객의 마일리지를 10% 인상하세요

UPDATE SELECT
• WHERE절에서 서브쿼리 사용
*/
SELECT 고객.*
FROM 고객;

UPDATE 고객
SET 고객.마일리지 = 고객.마일리지 * 1.1
WHERE 고객.고객번호 IN (
	SELECT 주문.고객번호
    FROM 주문    
);

UPDATE 고객, 
	(
		SELECT DISTINCT 고객번호 
        FROM 주문
	) AS 주문고객
SET 고객.마일리지 = 고객.마일리지 * 1.1
WHERE 고객.고객번호 IN (주문고객.고객번호);

SELECT * FROM 고객
WHERE 고객번호 IN (SELECT DISTINCT 고객번호 FROM 주문);



/*
[예제 7-14] 마일리지등급이 ‘S’인 고객의 마일리지에 1000점씩 추가하세요.
UPDATE JOIN
• INNER JOIN을 사용하여 다른 테이블의 행과 일치하는 행을 수정할 수 있음
*/
-- ANSI SQL 표현
UPDATE 고객
INNER JOIN 마일리지등급 ON 고객.마일리지 BETWEEN 마일리지등급.하한마일리지 
											 AND 마일리지등급.상한마일리지
SET 고객.마일리지 = 고객.마일리지 + 1000
WHERE 마일리지등급.등급명 = 'S';


-- Non-ANSI SQL 표현
UPDATE 고객, 마일리지등급
SET 고객.마일리지 = 고객.마일리지 + 1000
WHERE 고객.마일리지 BETWEEN 마일리지등급.하한마일리지 
						AND 마일리지등급.상한마일리지
						AND 마일리지등급.등급명 = 'S';
    
    
SELECT 고객번호, 고객회사명, 마일리지
FROM 고객
INNER JOIN 마일리지등급 ON 마일리지 BETWEEN 하한마일리지 AND 상한마일리지
WHERE 마일리지등급.등급명 = 'S';
    
    

/*    
[예제 7-15] 주문 테이블에는 존재하나 주문세부 테이블에는 존재하지 않는 주문번호를 주문 테이블에서 삭제하
세요.

DELETE SELECT : DELETE문에서도 삭제할 레코드를 찾기 위하여 서브쿼리를 사용할 수 있음
*/
DELETE FROM 주문
WHERE 주문.주문번호 NOT IN (
	SELECT 주문세부.주문번호
    FROM 주문세부
);

SELECT *
FROM 주문;



/*
 [예제 7-16] 주문번호 ‘H0248’에 대한 내역을 주문 테이블과 주문세부 테이블에서 모두 삭제하세요. 하나의 문장
으로 작업을 수행해보세요.
• 주문 테이블, 주문세부 테이블에 주문번호 ‘H0248’이 존재하는지 확인하기

DELETE JOIN :
 - INNER JOIN을 사용하여 두 테이블에서 일치하는 행을 모두 삭제할 수 있음
 - LEFT OUTER JOIN을 사용하여 일치하지 않는 행을 삭제할 수도 있음
*/

SELECT 주문.주문번호, 주문세부.주문번호
FROM 주문 INNER JOIN 주문세부 ON 주문세부.주문번호 = 주문.주문번호
WHERE 주문.주문번호 = 'H0248';

-- ANSI SQL 표현
DELETE 주문, 주문세부
FROM 주문 INNER JOIN 주문세부 ON 주문.주문번호 = 주문세부.주문번호
WHERE 주문.주문번호 = 'H0248';


-- Non-ANSI SQL 표현
DELETE 주문, 주문세부
FROM 주문, 주문세부
WHERE 주문.주문번호 = 주문세부.주문번호 AND 주문.주문번호 = 'H0248';

SELECT * FROM 주문 WHERE 주문번호 = 'H0248';
SELECT * FROM 주문세부 WHERE 주문번호 = 'H0248';



/*
 [예제 7-17] 한 번도 주문한 적이 없는 고객의 정보를 삭제하세요.
• 한 번도 주문한 적이 없는 고객 검색하기
 - DELETE JOIN
*/
DELETE 고객
FROM 고객 LEFT JOIN 주문 ON 주문.고객번호 = 고객.고객번호
WHERE 주문.주문번호 IS NULL;

DELETE 고객.*
FROM 고객
LEFT JOIN 주문 ON 고객.고객번호 = 주문.고객번호
WHERE 주문.주문번호 IS NULL;


SELECT 고객.*
FROM 고객
LEFT JOIN 주문 ON 고객.고객번호 = 주문.고객번호
WHERE 주문.주문번호 IS NULL;

    
    
    
