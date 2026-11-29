-- Transactions — MySQL (from lecture screenshots, 2026-11-29)
-- Part 1: create + first transaction (transfer 50 from Adam to Bob)

create database prime;

create table accounts(
id int primary key auto_increment,
name varchar(50),
balance decimal(10,2)
);

insert into accounts (name, balance) values
('Adam', 500.00),
('Bob', 300.00),
('Charlie', 1000.0);

select * from accounts;

start transaction;

update accounts set balance  = balance - 50 where id = 1;
update accounts set balance  = balance + 50 where id = 2;

commit;

-- Part 2: savepoint example (wallet top-up, then partial rollback)

start transaction;

update accounts set balance  = balance + 100 where id = 1;
savepoint after_wallet_topup;

update accounts set balance  = balance + 10 where id = 1;

rollback to after_wallet_topup;
commit;
