
/*
[예제 8-1] 한빛학사 데이터베이스를 생성하세요.
*/
CREATE DATABASE 한빛학사;


/*
[예제 8-2] 다음과 같이 한빛학사 데이터베이스에 학과 테이블을 생성하고, 레코드 3건을 삽입하세요.
*/
CREATE TABLE 학과
(
	학과번호 CHAR(2) PRIMARY KEY,
    학과명 VARCHAR(20), 
    학과장명 VARCHAR(20)
);

DELETE 학과 FROM 학과;

INSERT INTO 학과 VALUES
	('AA', '컴퓨터공학과', '배경민'),
	('BB', '소프트웨어학과', '김남준'),
	('CC', '디자인융합과', '박선영');

SELECT 학과.* FROM 학과;



/*
 [예제 8-3] 다음과 같이 학생 테이블을 생성하고, 레코드 3건을 삽입하세요.
 */
 CREATE TABLE 학생
 (
	학번 CHAR(5) PRIMARY KEY,
    이름 VARCHAR(20),
	생일 DATE, 
    연락처 VARCHAR(20), 
    학과번호 CHAR(2)   
 );
 
 DROP TABLE 학생;
 
 INSERT INTO 학생 (학번, 이름, 생일, 연락처, 학과번호) 
 VALUES 
	('S0001', '이윤주', '2020-01-03', '010-111-1111', 'AA' ),
	('S0002', '이승은', '2020-02-03', NULL, 'AA' ),
	('S0003', '백재용', '2020-03-03', '010-333-3333', 'DD' );
    
 SELECT 학생학생.* FROM 학생;  
 
 
 /*
  [예제 8-4] 학생 테이블을 사용하여 휴학생 테이블을 생성하세요. 이때 데이터는 복사하지 않고, 
		구조만 복사하세요.
*/
CREATE TABLE 휴학생 LIKE 학생; 	

CREATE TABLE 휴학생 AS 
	SELECT * 
	FROM 학생 
    WHERE 1 = 2;

SELECT * FROM 휴학생;
 
 
 
 
 /*
  [예제 8-5] 휘트니스센터의 회원을 관리하는 테이블을 만드세요. 이때 체질량지수가 자동 계산되어 
			저장되도록 GENERATED 컬럼으로 설정하세요.
 */
 CREATE TABLE 회원
 (
	아이디 VARCHAR(20) PRIMARY KEY, 
    회원명 VARCHAR(20), 
    키 INT, 
    몸무게 INT, 
    체질량지수 DECIMAL(6, 2)
		GENERATED ALWAYS AS 
        (
			몸무게 / NULLIF(POWER(키/100.0, 2), 0)
        ) STORED   
 );
 
 DROP TABLE 회원;
 
INSERT INTO 회원 (아이디, 회원명, 키, 몸무게)
	VALUES ('M001', '김민수', 175, 70),
		   ('M002', '정우영', 183, 83);

SELECT 아이디, 회원명, 키, 몸무게, 체질량지수
FROM 회원;




/*
[예제 8-6] 학생 테이블에 성별 컬럼을 추가하세요
*/
ALTER TABLE 학생 ADD COLUMN 성별 CHAR(1);
SELECT * FROM 학생;
 
 
/*
[예제 8-7] 학생 테이블에 성별 컬럼을 추가하세요. 변경 
*/
ALTER TABLE 학생 MODIFY COLUMN 성별 CHAR(2);
SELECT * FROM 학생;



/*
[예제 8-8] 학생 테이블에서 연락처 컬럼명을 휴대폰번호로 변경하세요.
*/
ALTER TABLE 학생 CHANGE COLUMN 연락처 휴대폰번호 VARCHAR(20);
SELECT * FROM 학생;



/*
[예제 8-9] 학생 테이블에서 성별 컬럼을 삭제하세요
*/
ALTER TABLE 학생 DROP COLUMN 성별;
SELECT * FROM 학생;


/*
[예제 8-10] 휴학생 테이블명을 졸업생 테이블명으로 변경하세요.
*/
ALTER TABLE 휴학생 RENAME 졸업생;



/*
[예제 8-11] 학과 테이블과 학생 테이블을 삭제하세요
*/
DROP TABLE 학과;
DROP TABLE 학생;



/*
[예제 8-12] 제약조건을 추가하여 학과 테이블을 다시 생성하세요.
*/
-- 컬럼 레벨 
CREATE TABLE 학과
(
	학과번호 CHAR(2) PRIMARY KEY, 
    학과명 VARCHAR(20) NOT NULL , 
    학과장명 VARCHAR(20)
);

--  테이블 레벨 
CREATE TABLE 학과 
(
	학과번호 CHAR(2), 
    학과명 VARCHAR(20) NOT NULL, 
    학과장명 VARCHAR(20),
    PRIMARY KEY (학과번호)
);

SELECT * FROM 학과;


/*
[예제 8-13] 제약조건을 추가하여 학생 테이블을 다시 생성하세요.
*/
-- 컬럼 레벨 
CREATE TABLE 학생 
(
	학번 CHAR(5) PRIMARY KEY, 
    이름 VARCHAR(20) NOT NULL, 
    생일 DATE NOT NULL, 
    연락처 VARCHAR(20) UNIQUE,
    학과번호 CHAR(2), 
    성별 CHAR(1) CHECK (성별 IN ('남', '여')),    
    등록일 DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (학과번호) REFERENCES 학과 (학과번호)
);


-- 테이블 레벨 
CREATE TABLE 학생 
(
	학번 CHAR(5), 
    이름 VARCHAR(20) NOT NULL, 
    생일 DATE NOT NULL, 
    연락처 VARCHAR(20),
    학과번호 CHAR(2), 
    성별 CHAR(1),    
    등록일 DATE DEFAULT (CURRENT_DATE),
    
    PRIMARY KEY (학번), 
    UNIQUE (연락처), 
    FOREIGN KEY (학과번호) REFERENCES 학과 (학과번호), 
    CHECK (성별 IN ('남', '여'))
);



/*
[예제 8-14] 제약조건을 추가하여 과목 테이블을 생성하세요.
*/
CREATE TABLE 과목
(
	과목번호 CHAR(5) PRIMARY KEY, 
    과목명 VARCHAR(20) NOT NULL,
    학점 INT NOT NULL CHECK (학점 BETWEEN 2 AND 4), 
    구분 VARCHAR(20) CHECK ( 구분 IN ('전공','교양','일반' ))
);



/*
⚫ [예제 8-15] 제약조건을 추가하여 수강_1 테이블을 생성하세요. 
		기본키는 수강년도, 수강학기, 학번, 과목번호를 모두 포함하세요.
*/
CREATE TABLE 수강_1
(
	수강년도 CHAR(4) NOT NULL, 
    수강학기 VARCHAR(20) NOT NULL 
		CHECK (수강학기 IN ('1학기', '2학기', '여름학기', '겨울학기')), 
    학번 CHAR(5) NOT NULL, 
    과목번호 CHAR(5) NOT NULL, 
    성적 DECIMAL(3,2) CHECK ( 성적 BETWEEN 0 AND 4.5 ),
    
	PRIMARY KEY (수강년도, 수강학기, 학번, 과목번호),
    FOREIGN KEY (학번) REFERENCES 학생 (학번),
    FOREIGN KEY (과목번호) REFERENCES 과목 (과목번호)   
);

SELECT * FROM 수강_1;

DROP TABLE 수강_1;



/*
 [예제 8-16] 수강번호라는 대리키를 기본키로 하는 제약조건을 추가하여 수강_2 테이블을 생성하세요. 수강번호
는 일련번호로 생성하세요
*/
CREATE TABLE 수강_2
(
	수강번호 INT PRIMARY KEY AUTO_INCREMENT, 
	수강년도 CHAR(4) NOT NULL, 
    수강학기 VARCHAR(20) NOT NULL 
		CHECK (수강학기 IN ('1학기', '2학기', '여름학기', '겨울학기')), 
    학번 CHAR(5) NOT NULL, 
    과목번호 CHAR(5) NOT NULL, 
    성적 DECIMAL(3,2) CHECK ( 성적 BETWEEN 0 AND 4.5 ),
    
    FOREIGN KEY (학번) REFERENCES 학생 (학번),
    FOREIGN KEY (과목번호) REFERENCES 과목 (과목번호)   
);


/*
[예제 8-17] 학과 테이블에 다음과 같이 레코드 3건을 추가하세요. 오류가 발생한다면 이유가 무엇인지 생각해
봅니다.
*/

INSERT INTO 학과
VALUES ('AA', '컴퓨터공학과', '배경민');

-- PRIMARY KEY 중복으로 에러 
INSERT INTO 학과
VALUES ('AA', '소프트웨어학과', '김남준');

INSERT INTO 학과
VALUES ('CC', '디자인융합학과', '박선영');

SELECT * FROM 학과;



/*
 [예제 8-18] 학생 테이블에 다음과 같이 레코드 3건을 추가하세요. 오류가 발생한다면 이유가 
		무엇인지 생각해 봅니다.
*/
INSERT INTO 학생(학번, 이름, 생일, 학과번호)
VALUES('S0001', '이윤주', '2020-01-30', 'AA');

-- PRIMARY KEY 가 없음 
INSERT INTO 학생(학번, 이름, 생일, 학과번호)
VALUE('S0002','이승은', '2021-02-23', 'BB');

-- 학과번호가 학과 테이블에 없음 
INSERT INTO 학생(학번, 이름, 생일, 학과번호)
VALUE('S0003', '백재용', '2018-03-31', 'CC');

SELECT 학생.* FROM 학생;




/*
 [예제 8-19] 과목 테이블에 다음과 같이 레코드 3건을 추가하세요. 오류가 발생한다면 이유가 무엇인지 생각해
봅니다.
*/

-- 학점 컴럼이 빠졌음!! 
INSERT INTO 과목 ( 과목번호, 과목명, 구분, 학점 )
	VALUES ('C0001', '데이터베이스실습', '전공', 3);
    
-- 학점은 2~4 까지 임력해야 함
INSERT INTO 과목 ( 과목번호, 과목명, 구분, 학점)
	VALUES ('C0002', '데이터메이스 설계와 구축', '전공', 5);

INSERT INTO 과목 ( 과목번호, 과목명, 구분, 학점 ) 
	VALUES ('C0003', '데이터 분석', '전공', 3);
  
  
  

/*
[예제 8-20] 수강_1 테이블에 다음과 같이 레코드 4건을 추가하세요. 오류가 발생한다면 이유가 무엇인지 
	생각 해봅니다.
*/

SELECT 학생.* FROM 학생;
SELECT 과목.* FROM 과목;
SELECT 수강_1.* FROM 수강_1;

INSERT INTO 수강_1 ( 수강년도, 수강학기, 학번, 과목번호, 성적 ) 
	VALUES('2023', '1학기', 'S0001', 'C0001', 4.3);    
    
INSERT INTO 수강_1 ( 수강년도, 수강학기, 학번, 과목번호, 성적 ) 
	VALUES('2023', '1학기', 'S0001', 'C0002', 4.4);
    
INSERT INTO 수강_1 ( 수강년도, 수강학기, 학번, 과목번호, 성적 ) 
	VALUES('2023', '1학기', 'S0001', 'C0002', 4.6);
    
INSERT INTO 수강_1 ( 수강년도, 수강학기, 학번, 과목번호, 성적 ) 
	VALUES('2023', '1학기', 'S0002', 'C0002', 4.3);
    
DESC 학과;
DESC 과목;
DESC 수강_1;




/*
[예제 8-21] 수강_1에서 넣은 것과 동일하게 수강_2 테이블에 2개의 레코드를 추가해보세요
*/
INSERT INTO 수강_2(수강년도, 수강학기, 학번, 과목번호, 성적)
	VALUES ( '2023', '1학기', 'S0001', 'C0001', 4.3 );
    
INSERT INTO 수강_2(수강년도, 수강학기, 학번, 과목번호, 성적)
	VALUE ( '2023', '1학기', 'S0001', 'C0001', 4.5);
    
SELECT 수강_2.* FROM 수강_2;


/*
[예제 8-22] 학생 테이블의 학번 컬럼에 CHECK 제약조건을 추가하세요
*/
-- 학번은 S 로 시작 
ALTER TABLE 학생 ADD CONSTRAINT CHECK(학번 LIKE 'S%');


/*
[예제 8-23] 학생 테이블에 설정되어 있는 제약조건 명세를 확인하세요.
*/
SELECT * 
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = '한빛학사' AND TABLE_NAME = '학생';
    

/*
[예제 8-24] 학생 테이블에 설정되어 있는 제약조건 중 연락처에 설정되어 있는 제약조건을 삭제하세요
*/
ALTER TABLE 학생 DROP CONSTRAINT 연락처;
    

/*
[예제 8-25] 성별 컬럼에 설정되어 있는 CHECK 제약조건을 삭제하세요
*/
ALTER TABLE 학생 DROP CONSTRAINT 학생_chk_1;
ALTER TABLE 학생 DROP CONSTRAINT 학생_chk_2;
ALTER TABLE 학생 ADD CHECK(학번 LIKE 'S%');



/*
 [예제 8-26] [예제 8-13]에 있는 학생 테이블의 구조를 사용하여 학생_2 테이블을 생성하세요. 
			이때 제약조건명을 지정하여 생성하세요.
*/

CREATE TABLE 학생_2
(
	학번 CHAR(5), 
    이름 VARCHAR(20) NOT NULL, 
	생일 DATE NOT NULL, 
    연락처 VARCHAR(20), 
    학과번호 CHAR(2), 
    성별 CHAR(1),
    등록일 DATE DEFAULT(CURDATE()),
    
    PRIMARY KEY(학번), 
    CONSTRAINT UK_학생2_연락처 UNIQUE(연락처),
    CONSTRAINT CF_학생2_성별 CHECK(성별 IN ('남', '여')),
    CONSTRAINT FK_학생2_학과번호 FOREIGN KEY(학과번호) REFERENCES 학과(학과번호)
);

DESC 학생_2;

SELECT * 
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = '한빛학사' AND TABLE_NAME = '학생_2';


/*
[예제 8-27] 수강평가 테이블을 생성하세요. 이때 평가 순번은 자동번호로 생성합니다. 또한 과목 테이블에서 레
코드를 삭제하면 수강평가 테이블에서도 해당 과목에 대한 평가 레코드가 삭제되도록 옵션을 설정하세요.
*/

CREATE TABLE 수강평가
(
	평가순번 INT PRIMARY KEY AUTO_INCREMENT, 
    학번 CHAR(5) NOT NULL, 
    과목번호 CHAR(5) NOT NULL, 
    평점 INT CHECK(평점 BETWEEN 0 AND 5),
    과목평가 VARCHAR(500), 
    평가일시 DATETIME DEFAULT CURRENT_TIMESTAMP, 
    
    FOREIGN KEY(학번) REFERENCES 학생(학번), 
    
    -- 과목테이블의 과목번호 연결 과목데이틀의 항목 삭제시 연결된 수강평가 정보 삭제!!
    FOREIGN KEY(과목번호) REFERENCES 과목(과목번호) ON DELETE CASCADE
);



/*
 [예제 8-28] 수강평가 테이블에 4건의 레코드를 추가하세요.
*/
INSERT INTO 수강평가(학번, 과목번호, 평점, 과목평가)
	VALUES ('S0001', 'C0001', 5, 'SQL학습에 도움이 되었습니다.'),
		('S0001', 'C0003', 5, 'SQL 활용을 배워서 좋았습니다.'),
		('S0002', 'C0003', 5, '데이터 분석에 관심이 생겼습니다.'),
		('S0003', 'C0003', 5, '머신러닝과 시각화 부분이 유용했습니다.');
        
        
SELECT 학생.* FROM 학생;
SELECT 수강평가.* FROM 수강평가;



/*
[예제 8-29] 과목 테이블에서 ‘C0003’ 과목을 삭제하세요. 그리고 과목 테이블과 수강평가 테이블에서 결과를 확
인해봅니다
*/
DELETE FROM 과목 WHERE 과목번호 = 'C0003';

SELECT * FROM 과목;
SELECT * FROM 수강평가;



/*
[예제 8-30] 과목 테이블에서 ‘C0001’ 과목을 삭제하세요. 오류가 난다면 이유를 생각해봅니다.
*/
DELETE FROM 과목 WHERE 과목번호 = 'C0001';

SELECT * FROM 과목;

SELECT * 
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = '한빛학사' AND TABLE_NAME = '수강_1';
        
        