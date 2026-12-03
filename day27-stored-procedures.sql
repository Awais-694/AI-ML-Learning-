create database if not exists proc_demo;
use proc_demo;

create table accounts(
account_id int primary key,
holder_name varchar(50),
balance decimal(10,2)
);

insert into accounts(account_id, holder_name, balance) values 
(1, 'Adam', 500.00),
(2, 'Bob', 300.00),
(3, 'Charlie', 1000.00);

delimiter $$

create procedure check_balance(in acc_id int)
begin 
     select holder_name, balance
     from accounts 
     where account_id  = acc_id;
     end$$
     
     
     delimiter ;
     
     
     call check_balance(1);
     
     
     DELIMITER $$

CREATE PROCEDURE check_all_balances()
BEGIN
    SELECT account_id, holder_name, balance
    FROM accounts;
END $$

DELIMITER ;


CALL check_all_balances();
