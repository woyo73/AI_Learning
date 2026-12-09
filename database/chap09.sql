/*
 [예제 9-1] 한빛무역 데이터베이스에서 사원 테이블을 사용하여 사원의 이름, 집전화, 입사일, 주소를 보이는 뷰
를 작성하세요.
*/
USE 한및무역;

SELECT 이름, 집전화 AS 전화번호, 입사일, 주소 FROM 사원;

CREATE VIEW view_사원 AS 
	SELECT 이름, 집전화 AS 전화번호, 입사일, 주소
    FROM 사원;    
    
SELECT * FROM view_사원;
SELECT * FROM 사원;


/*
[예제 9-2] 제품 테이블, 주문세부 테이블을 조인하여 제품명과 주문수량합을 보이는 뷰를 작성하세요
*/
CREATE VIEW view_제품별주문수량합 as 
	SELECT 제품명, SUM(주문세부.주문수량) AS 주문수량합
    FROM 제품 
		INNER JOIN 주문세부 ON 제품.제품번호 = 주문세부.제품번호
        GROUP BY 제품.제품명;
		
DROP VIEW view_제품별주문수량합;
         
SELECT * FROM view_제품별주문수량합;


/*
[예제 9-3] ‘여’ 사원에 대하여 사원의 이름, 집전화, 입사일, 주소, 성별을 보이는 뷰를 작성하세요
*/
CREATE VIEW view_사원_여 AS
	SELECT 이름, 집전화 AS 전화번호, 입사일, 주소, 성별 
    FROM 사원
    WHERE 사원.성별 = '여';
    
SELECT * FROM view_사원_여;


/*
[예제 9-4] [예제 9-3]에서 생성한 ‘view_사원_여’ 뷰로 전화번호에 ‘88’이 들어간 사원의 정보를 검색하세요
*/
SELECT 이름, 전화번호, 입사일, 주소, 성별 
FROM view_사원_여
WHERE 전화번호 LIKE '%88%';


/*
[예제 9-5] [예제 9-2]에서 생성한 ‘view_제품별주문수량합’ 뷰로 주문수량합이 1,200개 이상인 레코드를 검색하
세요.
*/
SELECT 제품명, 주문수량합 
FROM view_제품별주문수량합
WHERE view_제품별주문수량합.주문수량합 >= 1200;



/*
[예제 9-6] ‘view_사원’ 뷰의 메타 정보를 확인하세요
*/
SELECT * 
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_NAME = 'view_사원';


SHOW CREATE VIEW view_사원;


/*
[예제 9-7] ‘view_사원’ 뷰를 삭제하세요
*/
DROP VIEW view_사원;



/*
 [예제 9-8] [예제 9-3]에서 작성한 ‘view_사원_여’ 뷰를 사용하여 다음 레코드를 삽입하세요. 오류가 발생한다면
이유를 생각해보세요.
• 이름: 황여름, 전화번호: (02)587-4989, 입사일: 2023-02-10, 주소: 서울시 강남구 청담동 23-5, 성별: 여
*/
INSERT INTO view_사원_여(사원번호, 이름, 전화번호, 입사일, 주소, 성별)
	VALUES('E12','황여름', '(02)587-4989', '2023-02-10', '서울시 강남구 청담동 23-5', '여');


SELECT * FROM view_사원_여;
SHOW CREATE VIEW view_사원_여;
SHOW CREATE TABLE 사원;


ALTER VIEW view_사원_여 AS 
	SELECT 사원번호, 이름, 집전화 AS 전화번호, 입사일, 주소, 성별
    FROM 사원
    WHERE 성별 = '여';
    
    
    
/*
[예제 9-9] [예제 9-2]에서 작성한 ‘view_제품별주문수량합’ 뷰를 사용하여 레코드를 삽입하세요. 오류가 난다면
이유를 생각해보세요.
• 제품명: 단짠 새우깡, 주문수량합: 250
*/
INSERT INTO view_제품별주문수량합 
	VALUES('단짠 새우깡', '250');
    
    
    
/*
 [예제 9-10] ‘view_사원_여’ 뷰를 사용하여 ‘남’ 사원 정보를 추가하고, 결과를 확인하세요.
• 사원번호: E13, 이름: 강겨울, 입사일: 2023-02-10, 주소: 서울시 성북구 장위동 123-7, 성별: 남
*/

CREATE OR REPLACE VIEW view_사원_여 AS
SELECT 사원번호, 이름, 집전화 AS 전화번호, 입사일, 주소, 성별
FROM 사원
WHERE 성별 = '여'
WITH CHECK OPTION;

INSERT INTO view_사원_여 (사원번호, 이름, 입사일, 주소, 성별 )
	VALUES('E14', '강겨울2', '2023-02-10', '서울시 성북구 장위동 123-7', '여');
    


SELECT * FROM view_사원_여;
SELECT * FROM 사원;


/*
 [예제 9-11] 날씨 테이블과 인덱스를 생성하세요.
• 컬럼: 년도 INT, 월 INT, 일 INT, 도시 VARCHAR(20), 기온 NUMERIC(3,1), 습도 INT
• 기본키: 년도 + 월 + 일 + 도시
• 보조 인덱스: 기온, 도시
*/
CREATE TABLE 날씨
(
	년도 INT, 
    월 INT, 
    일 INT, 
    도시 VARCHAR(20), 
    기온 NUMERIC(3,1), 
    습도 INT, 
    
    PRIMARY KEY(년도, 월, 일, 도시),
    INDEX 기온인덱스(기온),
	INDEX 도시인덱스(도시)
);

DESC 날씨;

-- 트리거, 시퀀셜 등 다른 것들도 더 공부해야할것들이 있다~~  


