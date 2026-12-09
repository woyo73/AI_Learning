/*
[예제 3-1] 영문 ‘HELLO’와 한글 ‘안녕’의 문자 개수를 세고 결과를 확인하세요.
*/
SELECT CHAR_LENGTH('HELLO'), LENGTH('HELLO'), CHAR_LENGTH('안녕'), LENGTH('안녕');

/*
 [예제 3-2] CONCAT( ) 함수와 CONCAT_WS( ) 함수를 사용하여 문자열을 연결했을 때의 결과값을 비교하세요
*/
SELECT CONCAT('DREAMS', 'COME', 'TRUE'), concat_ws('-', '2023', '01', '29');

/*
[예제 3-3] ‘문자형 처리 함수’ 문자열에서 지정한 길이만큼 문자열을 반환하세요
*/
SELECT LEFT('0123456789', 2), RIGHT('0123456789', 2), SUBSTR('0123456789', 3), SUBSTRING('0123456789', 2, 3);


/*
 [예제 3-4] ‘서울시 동작구 흑석로’에서 앞/뒤 2번째 위치에 있는 공백(‘ ’)을 기준으로 문자열을 분리한 결과를 확인하세요
*/
SELECT SUBSTRING_INDEX('서울시 동작구 흑석로', ' ', 3);

/*
[예제 3-5] ‘SQL’ 문자열의 앞 7칸에 # 기호를 채우고, SQL 뒤 2칸에는 * 기호를 채우세요.
*/
SELECT LPAD('SQL', 7, '#'), RPAD('SQL', 5, '*');

/*
[예제 3-6] ‘ SQL ’ 문자열의 앞/뒤에 있는 공백을 제거하고, 결과를 문자열의 길이로 확인하세요
*/
SELECT	LENGTH(' SQL'), LENGTH(LTRIM(' SQL ')), LENGTH(RTRIM(' SQL ')), length(TRIM(' SQL '));

/*
[예제 3-7] ‘abcSQLabcabc’에서 BOTH/LEADING/TRAILING을 사용하여 앞뒤에 있는 ‘abc’ 문자열을 제거하세요.
*/
SELECT TRIM(BOTH 'abc' FROM 'abcSQLabcabc'),			-- 양쪽제거 
	TRIM(LEADING  'abc' FROM 'abcSQLabcabc'), 			-- 왼쪽제거
    TRIM(TRAILING  'abc' FROM 'abcSQLabcabc'); 			-- 오른쪽제거 
	
/*
[예제 3-8] 문자열의 위치를 찾는 4가지 함수 FIELD( ), FIND_IN_SET( ), INSTR( ), LOCATE( )를 사용하고 결과를 확인하세요.
*/
SELECT FIELD('JAVA', 'SQL', 'JAVA', 'C'), 
	FIND_IN_SET('JAVA', 'SQL,JAVA,C'), 
    INSTR('네 인생을 살아라', '인생'),
    LOCATE('인생', '네 인생을 살아라');

/*
[예제 3-9] 문자열 리스트에서 두 번째 위치에 있는 문자열리 무엇인지 찾으세요
*/
SELECT ELT(2, 'SQL', 'JAVA', 'C'), FIELD('JAVA', 'SQL', 'C', 'JAVA');


/*
[예제 3-10] REPEAT( )를 사용하여 ‘*’ 5개를 반복하세요
*/
SELECT REPEAT('*', 5);


/*
[예제 3-11] ‘.’로 구분되어 있는 전화번호의 구분자를 ‘–’로 대체하세요
*/
SELECT REPLACE('010.1234.5678', '.', '-');
 
 
 /*
 [예제 3-12] ‘OLLEH’를 맨 뒤쪽의 문자부터 나타내세요.
 */
SELECT REVERSE('OLLEH');


/*
[예제 3-13] 123.56에 대해 CEILING( ), FLOOR( ), ROUND( ), TRUNCATE( )를 사용한 결과를 확인하세요.
*/
SELECT CEILING(123.56), FLOOR(123.56), ROUND(123.56, 1), TRUNCATE(123.56,1);

/*
[예제 3-14] -120과 120의 절댓값과 음수, 양수 여부를 판별하세요.
ABS() 절대값 반환 
SIGN() 음수면 -, 양수면 1 반환
*/
SELECT ABS(-120), ABS(120), SIGN(-120), SIGN(120);


/*
[예제 3-15] 203을 4로 나눈 나머지를 확인하세요
MOD() -> 나머지를 구하는 함수로 세가지 방법을 사용 할 수 있음!! 
*/
SELECT MOD(203,4), 203%4, 203 MOD 4;


/*
 [예제 3-16] 제곱과 제곱근, 랜덤값을 구하는 함수를 사용하고, 그 결과를 보이세요.
 POWER() : n제곱승 값을 반환하는 함수
 SQRT() : 제곱근 값을 반환하는 함수 
 RAND() : 0과 1사이 임의의 실수 값을 반환 하는 함수 ( 시드설정가능, 임의의 정수도 만들수있음 ROUND(), TRUNCATE() ) 
*/
SELECT POWER(2, 3), SQRT(16), RAND(), RAND(100), ROUND(RAND() * 100);


/*
[예제 3-17] 현재 날짜와 시간을 다양한 형태로 반환하세요
NOW(), SYSDATE() : 시스템의 현재 날짜와 시간을 반환함한빛무역
CURDATE() : 시스템의 현재 날짜를 반환함
CURTIME() : 시스템의 현재 시간을 반환함
*/
SELECT NOW(), SYSDATE(), CURDATE(), CURTIME();



/*
[예제 3-18] 날짜에 관한 다양한 함수의 결과를 확인하세요.
DATEDIFF() : 기간을 일자 기준으로 반환 함 
TIMESTAMPDIFF() : 기간을 지정한 단위 기준으로 보여줌 
*/
SELECT NOW(), 
	DATEDIFF('2025-12-20', NOW()), DATEDIFF(NOW(), '2025-12-20'), 
    TIMESTAMPDIFF(MONTH, NOW(), '2025-12-20'), 
    TIMESTAMPDIFF(DAY, NOW(), '2025-12-20');
    
    


/*
[예제 3-20] 오늘 날짜 및 오늘 날짜로부터 50일 후, 50개월 후, 50시간 전의 날짜를 확인하세요.
ADDDATE() : 지정한 날짜를 기준으로 그 기간만큼 더한 날짜를 반환 하는 함수 
SUBDATE() : 기간만큼 뺀 날짜를 반환함 
*/
SELECT NOW(), ADDDATE(NOW(), 50), ADDDATE(NOW(), INTERVAL 50 DAY), ADDDATE(NOW(), INTERVAL 50 MONTH), ADDDATE(NOW(), INTERVAL 50 HOUR);


/*
[예제 3-21] 오늘 날짜를 기준으로 이번 달 마지막 날짜와 일 년 중 몇 일째인지, 그리고 월 이름과 요일을 확인하세요.
LAST_DAY() : 해당 월의 마지막 일자를 반환함
DAYOFYEAR() : 현재 연도에서 며칠이 지났는지를 반환함 
MONTHNAME() : 월을 영문으로, WEEKDAY()는 요일을 정수로 보여줌 
*/
SELECT NOW(), LAST_DAY(NOW()), DAYOFYEAR(NOW()), MONTHNAME(NOW()), WEEKDAY(NOW(), 1);


/*
[예제 3-22] 문자 ‘1’을 부호 없는 숫자 형식으로, 숫자 2를 문자 형식으로 변환하세요.
CAST(), CONVERT() : 원하는 형태로 데이터 타입을 변경하여 처리하거나 확인 할 수 있음 
데이터 타입 : CHAR, SIGNED(부호 있는 숫자), UNSIGNED(부호 없는 숫자), DATE, DATETIME, TIME, BINARY 등을 넣을 수 있음 
*/
SELECT CAST('1' AS UNSIGNED), CAST(2 AS CHAR(1)), CONVERT('1', UNSIGNED), CONVERT(2, CHAR(1));



/*
[예제 3-23] 12,500원짜리 제품을 450개 이상 주문한 금액이 5,000,000원 이상이면 ‘초과달성’, 미만이면 ‘미달성’이라고 보이세요
IF : IF(조건, 수식1, 수식2 ) : 조건의 결과가 참이면 수식1을 반환하고, 그렇지 않으면 수식2의 결과를 반환!! 
*/
SELECT IF(12500 * 450 > 50000000, '초과달성', '미달성');


/*
[예제 3-24] IFNULL( )의 첫 매개변수 값이 NULL인지 여부에 따라 어떻게 결과가 다르게 나오는지 확인하세요
NULL과 관련된 제어 흐름 함수 
IFNULL() : 수식1이 NULL이 아니면 수식1의 값을 반환하고, NULL이면 수식2의 값을 반환함
NULLIF() : 두 수식 값을 비교하여 값이 같으면 NULL을 반환 하고, 값이 다르면 수식1의 값을 반환함
*/
SELECT IFNULL(2, 0), IFNULL(NULL, 0), IFNULL(1/0, 'OK');


/*
[예제 3-25] NULLIF()을 사용하여 두 결과를 비교하세요.
같으면 NULL, 다르면 수식1 반환 
*/
SELECT NULLIF(12*10, 120), NULLIF(12*10, 1200);


/*
[예제 3-26] 주문 금액이 5,000,000원 이상이면 ‘초과달성’, 4,000,000원 이상이면 ‘달성’ 그 나머지는 ‘미달성’이라고 할 때, 12,500원짜리 제품을 450개 이상 주문했다면 어디에 해당하는지 보이세요.
CASE 문 : 함수는 아니지만 조건 비교가 여러개 일 때 유용함!! 
 - WHEN 조건1 THEN 값1 WHEN 조건2 THEN 값2 
 - 모든 조건을 만족하지 않으면 ELSE 다음에 값을 넣어줌 
 - CASE 문은 END로 마무리되어야 함!!  
*/
SELECT CASE WHEN 12500 * 450 > 5000000 THEN '초과달성'
	WHEN 12500 * 450 > 4000000 THEN '달성'
    ELSE '미달성' END;