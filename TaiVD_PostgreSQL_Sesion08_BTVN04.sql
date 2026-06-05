create database session08;

create schema btvn04;

set search_path to btvn04;

create table products
(
    id               serial primary key,
    name             varchar(100),
    price            numeric,
    discount_percent int
);

insert into products (name, price, discount_percent)
values ('sản phẩm 1', 100000.00, 20),
       ('sản phẩm 2', 200000.00, 60);

--1. Viết Procedure calculate_discount(p_id INT, OUT p_final_price NUMERIC) để:
--a. Lấy price và discount_percent của sản phẩm
--b. Tính giá sau giảm:
-- p_final_price = price - (price * discount_percent / 100)
--c. Nếu phần trăm giảm giá > 50, thì giới hạn chỉ còn 50%
--2. Cập nhật lại cột price trong bảng products thành giá sau giảm
create procedure calculate_discount(p_id int, out p_final_price numeric)
    language plpgsql
as
$$
declare
    v_price            numeric;
    v_discount_percent int;

begin
    select price, discount_percent
    into v_price, v_discount_percent
    from products
    where id = p_id;

    if v_price is null then
        p_final_price := 0;
        return;
    end if;

    if v_discount_percent > 50 then
        v_discount_percent := 50;
    end if;

    p_final_price := v_price - (v_price * v_discount_percent / 100);

    update products
    set price = p_final_price
    where id = p_id;

end;
$$;

--3. Gọi thử:
call calculate_discount(2, null);