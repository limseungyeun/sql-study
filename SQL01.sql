create database my_shop; -- 데이터 베이스 생성
use my_shop; -- 사용한다.
-- 테이블 정의(설계) : 필드 → 상품ID, 상품 이름, 가격, 재고 수량, 출시일 -- 
create table sample ( -- 관계형 데이터 베이스의 표 생성
	pro_id int primary key, -- 기본 키
    p_name varchar(100),  -- varchar : 가변 길이, 최대 100
    price int,
    quan int,
    re_data date 
	);
desc sample; -- 테이블의 구조 확인
show databases; -- 데이터 베이스 보기
show tables; -- 테이블을 보기
-- c(입력): insert
insert into sample (pro_id, p_name, price, quan, re_date)
value(1, '새우깡', 3000, 100, '2026-05-03');
-- r(읽기) : select
select * from sample;
insert into sample (pro_id, p_name, price, quan, re_date)
value(2, '양파링', 2500, 300, '2026-04-01');
select * from sample; 
select pro_id, p_name from sample;

-- u(갱신, 수정) : update

update sample set price = 5000 where pro_id = 1;
select * from sample;

-- 양파링 수량 1000개 수정

update sample set quan = 1000 where pro_id = 2;
select * from sample;

-- d(삭제): delete
delete from sample where pro_id = 2;
select * from sample;

