-- 주문 테이블
create table orders(
order_id int auto_increment primary key,
customer_id int not null,
product_id int not null,

quantity int not null -- 주문 수량 
constraint chk_order_quantity check(quantity >= 1),
-- constraint : 제약조건/ chk_order_quan(이름 명명)
-- check(quantity >= 1) : 수량이 1개 이상 체크

order_date datetime default current_timestamp,
o_status varchar(20) not null default '주문접수',

constraint fk_orders_customers foreign key(customer_id)
	references customers(customer_id)
    -- 주문 테이블의 customer_id(외래키)- 고객 테이블의 customer_id 연결
    on update cascade,
    -- cascade : 부모 테이블이 갱신(수정)/삭제되면 다른 자식 테이블도 같이 수정/삭제
    
    constraint fk_orders_products foreign key(product_id)
     references products(product_id)
     -- 주문 테이블의 product_id(외래키)- 상품 테이블의 product_id 연결
     -- fk_order_products:제약 조건마다 이름을 정함(우리가 만든 이름)
     on update cascade
     );
	desc orders;
    desc customers;
    use my_shop;
    desc customers;
    desc products;
    desc orders;


	-- alter table : 이미 만든 테이블 구조 변경
    -- 열추가: add column
    alter table customers
    add column point int not null default 0; -- 속성 추가 
    desc customers;
    select * from customers;
    
    -- 열(속성, 필드) 변경: modify column
    alter table customers
    modify column address varchar(300) not null;
    desc customers;
    
    -- 열 삭제 : drop column
    alter table customers
    drop column point; 
    desc customers;
    alter table orders
    alter o_status set default '주문접수 완료';
    desc orders;
    insert into customers
    (c_name, email, password, address, join_date) values
	('이순신', 'sunsin@naver.com', 'password123', '서울특별시 중구 세종대로', '2026-05-01 10:30:00'),
	('세종대왕', 'sejong@naver.com', 'password456', '서울특별시 종로구 사직로', '2025-04-01'),
	('장영실', 'young@naver.com', 'password789', '부산광역시 동래구 복천동', '2026-03-10');
    select * from customers;
    
    rename column name to c_name;
    alter table customers
    rename nolumn password to pass;
    desc customers;
drop table customers;
drop table orders;
drop table products;
-- 고객 테이블
create table customers (
   customer_id    int auto_increment primary key, 
    -- auto_increment: 자동 번호 부여  primary key: 기본키
    c_name varchar(50) not null, 
    -- varchar(50): 가변, 최대 50(메모리 낭비x)  / char(50): 고정 (메모리 낭비)
   email varchar(100) not null unique, 
    -- notnull: 공백안됨，unique: 중복 안됨(고유의 하나)
    password varchar(255) not null, -- 비번
    address varchar(200) not null, -- 주소
    join_date datetime default current_timestamp -- 가입 일시
    -- date: 날짜 datetime: 날짜/시간
    -- defualt: 기본값(입력하지 않아도 기본으로 들어가 있는 값)
    -- current_timestamp: 현재 날짜/시간
);
desc customers; -- desc: 구조 확인
drop table customers; -- drop: 삭제

-- 상품 테이블
create table products(
   product_id int auto_increment primary key,
    p_name varchar(100),
    descr text, -- 긴 문자열 (설명)
    price int not null,
    stock_quantity int not null default 0
);
desc products;

-- 주문테이블
create table orders(
   order_id int auto_increment primary key,
    customer_id int not null, -- 외래키
    product_id int not null, -- 외래키
    quantity int not null -- 주문 수량 
    constraint chk_order_quan check(quantity >= 1), -- 주문 수량이 1 개 이상이어야 한다.
    -- constraint: 제약조건/ chk_order_quan(조건 이름 명명 해야됨) 보통 check는 chk씀
    -- check(quantity >= 1) : 수량이 1개 이상 체크(check)
    order_date datetime default current_timestamp,
    o_status varchar(20) not null default '주문접수',
   
   constraint fk_order_customers foreign key (customer_id) -- 보통 fk는 외래키를 뜻함
     references customers(customer_id)  -- 참조 customers 테이블에서 customer_id로 참조함
     on update cascade, 
     -- cascade : 부모 테이블이 갱신(수정)/삭제되면 다른 자식 테이블도 같이 수정/삭제
    
    constraint fk_order_products foreign key(product_id)
    references products(product_id)
     -- 주문 테이블의 product_id(외래키)- 상품테이블의 product_id 연결
     -- fk_orders_products : 제약조건마다 이름을 정함(우리가 만든 이름)
     on update cascade
    );
    select * from customers;
    insert into customers 
 (c_name, email, password, address) values
 ('강감찬',  'kang@naver.com', 'password777',  '인천 남동구 구월동'   );
 select * from customers;
 desc products;
 insert into products
 (p_name, descr,price,stock_quantity)
value
('갤럭시', '최신 AI 탑제된 고성능 스마트폰', 1000000, 55);
select * from products;    
INSERT INTO products (p_name, descr, price, stock_quantity) VALUES
('LG 그램', '초경량 디자인과 강력한 성능을 자랑하는 노트북', 500000, 35),
('아이폰', '직관적인 사용자 경험을 제공하는 스마트폰', 800000, 55),
('에어팟', '편리한 사용성의 무선 이어폰', 200000, 110),
('알뜰폰', NULL, 300000, 100);
select * from products;
truncate table products;
desc orders;
insert into orders(customer_id, product_id, quanitity) VALUES
(1,1,1);
select * from orders;
-- 2. 테이블 비우기
-- TRUNCATE TABLE products;
-- 3. 외래키 체크 다시 활성화(필수!)
-- SET FORENIGN_KEY_CHECK = 1;
select * from products;
select * from customers;
select * from products;
select * from orders;
INSERT INTO orders (customer_id, product_id, quantity) VALUES
(1,1,1),
(2, 2, 1), -- 세종대왕 고객이 LG 그램 1개 주문
(3, 3, 1), -- 장영실 고객이 아이폰 1개 주문
(1, 4, 2), -- 이순신 고객이 에어팟 2개 추가 주문
(2, 2, 1); -- 세종대왕 고객이 LG 그램 1개 주문(추가 주문)
select * from orders;
update customers set customer_id=10
where customer_id=7;
select * from customers;
update customers set password = 'password100'
where customer_id=10;
select * from customers;
-- delete from customers
-- where customer_id=10;
SET SQL_SAFE_UPDATES = 1; -- 안전 모드 해제 (0 = OFF)
 update customers set password='password333'
where c_name='장영실';
select * from customers;
SET SQL_SAFE_UPDATES = 0; 
-- 인덱스 생성
create index i_price on products(price);
select * from products where price >= 500000;
-- view(뷰) : 데이터를 따로 저장하지 않음, 필요한 것만울 꺼내서 
-- 사용자에게 보여줌
create view v_masking as
	select
     customer_id,
     c_name,
     email,
     join_date
     from customers;
	select * from v_masking;
    create view v_seoul customers as
    select customer_id, c_name, address
    from customers
    where address like '%서울%'; -- 서울 포함
    -- like 와 같다, %: 모든 문자를 대체(공백도 대체)
    select * from v_seoul;
	select * from products;
    create view u_git as
    select p_name, descr, price
    from products
    where descr like '%ai%';
    select * from u_git;
    create view v_order_details as
    select 
    o.order_id,
    c.c_name as 고객이름,
    p.p_name as 상품명,
    o.order_date as 주분일시,
    o.o_status as 주문상태
    
    from orders o
    join customers c on o.customer_id = c.customer_id
    join products p on o.product_id=p.product_id;
    select * from v_order_details;
    -- order => a 
    create view v_orders_customers  as
select
      a.order_id as 주문번호,
      b.customer_id as 고객번호,
      b.c_name as 고객명,
      a.quantity as 수량    
    from orders a
    join customers b on a.customer_id = b.customer_id;
    select * from v_orders_customers;
    drop view v_masking;
    select c_name, address from customers;
    select * from products where price >= 700000;
     -- customers => join_date 가 2026-1-1 이후 조회 가능
	select * from customers
    where join_date >= '2026-1-1';
    select * from products
    where price >= 500000 and stock_quantity >= 50;
    -- where 조건, between 몇부터 and 몇까지 : 사이 범위
    select * from products
    where price not between 500000 and 1000000;
    -- in: 포함 여부 not in : 포함 안됨
    select * from products
    where p_name not in ('갤럭시','아이폰','에어팟');
    select * from customers
    where c_name like '%윤%';
    -- _(밑줄) : 한글자
    select * from customers
    where address not like '서울특별시%';
    