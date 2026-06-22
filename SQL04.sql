-- 주문 통계 테이블 -- 
CREATE TABLE order_stat (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(50),
    category VARCHAR(50), -- 카테고리
    product_name VARCHAR(100),
    price INT,
    quantity INT,
    order_date DATE
);
desc order_stat;
INSERT INTO order_stat (customer_name, category, product_name, price, quantity, order_date) VALUES
('이순신', '전자기기', '프리미엄 기계식 키보드', 150000, 1, '2025-05-10'),
('세종대왕', '도서', 'SQL 마스터링', 35000, 2, '2025-05-10'),
('신사임당', '가구', '인체공학 사무용 의자', 250000, 1, '2025-05-11'),
('이순신', '전자기기', '고성능 게이밍 마우스', 80000, 1, '2025-05-12'),
('세종대왕', '전자기기', '4K 모니터', 450000, 1, '2025-05-12'),
('장영실', '도서', '파이썬 데이터 분석', 40000, 3, '2025-05-13'),
('이순신', '문구', '고급 만년필 세트', 200000, 1, '2025-05-14'),
('세종대왕', '가구', '높이조절 스탠딩 데스크', 320000, 1, '2025-05-15'),
('신사임당', '전자기기', '노이즈캔슬링 블루투스 이어폰', 180000, 1, '2025-05-15'),
('장영실', '전자기기', '보조배터리 20000mAh', 50000, 2, '2025-05-16'),
('홍길동', NULL, 'USB-C 허브', 65000, 1, '2025-05-17'); 
-- 카테고리가 NULL인 데이터 추가
SELECT * from order_stat;
select count(customer_name) from order_stat;
-- count(표현식) : 개수 (null 제외)
SELECT count(category) from order_stat;
select count(*) from order_stat;
-- count(*): 전체 개수
select 
sum(price * quantity) as `총 매출액`
round (avg(price * quantity),1) as `평균 매출액`
from order_stat;
-- truncate table : 테이블 구조는 그대로 내옹만 전부 삭제
-- truncate(avg(price * quantity),1): 함수
-- : 소수 이하 버리는 함수
-- 집계함수(count, sum, avg, max, min~~)
select
min(order_date) as `최초 주문일`,
max(order_date) as `최근 주문일`
from order_stat;
select
count(costomer_name) as `총 주문건수`