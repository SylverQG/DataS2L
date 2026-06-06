CREATE DATABASE IF NOT EXISTS sql2L; -- 创建数据库

USE sql2L; -- 使用数据库
CREATE TABLE IF NOT EXISTS product (
    pid INT PRIMARY KEY AUTO_INCREMENT,
    pname VARCHAR(20),
    price double,
    category_id varchar(32)
); -- 创建商品表

-- 添加表数据
INSERT INTO product (pname, price, category_id) VALUES ('联想', 5000, 'c001');
INSERT INTO product (pname, price, category_id) VALUES ('小米', 4000, 'c001');
INSERT INTO product (pname, price, category_id) VALUES ('华为', 4500, 'c001');
INSERT INTO product (pname, price, category_id) VALUES ('OPPO', 1000, 'c001');
INSERT INTO product (pname, price, category_id) VALUES ('VIVO', 1200, 'c001');
INSERT INTO product (pname, price, category_id) VALUES ('海尔', 2300, 'c002');
INSERT INTO product (pname, price, category_id) VALUES ('TCL', 2000, 'c002');
INSERT INTO product (pname, price, category_id) VALUES ('喜茶', 25, 'c003');
INSERT INTO product (pname, price, category_id) VALUES ('蜜雪冰城', 7, 'c003');
INSERT INTO product (pname, price, category_id) VALUES ('可口可乐', 3, 'c003');
INSERT INTO product (pname, price, category_id) VALUES ('雪碧', 3, 'c003');
INSERT INTO product (pname, price, category_id) VALUES ('海底捞', 300, 'c004');
INSERT INTO product (pname, price, category_id) VALUES ('小龙坎', 260, 'c004');


-- 多表查询数据准备
CREATE DATABASE IF NOT EXISTS sql2L; -- 创建数据库
USE sql2L; -- 使用数据库

CREATE TABLE IF NOT EXISTS hero (
    hid INT PRIMARY KEY AUTO_INCREMENT,
    hname VARCHAR(20),
    kongfu_id INT
); -- 创建英雄表

CREATE TABLE IF NOT EXISTS kongfu (
    kid INT PRIMARY KEY AUTO_INCREMENT,
    kname VARCHAR(20)
); -- 创建功表

-- 添加表数据
INSERT INTO hero VALUES(1, '张三', 9),(2,'乔峰',1),(3,'王二',2),(4,'李四',3);
INSERT INTO kongfu VALUES(1,'降龙十八掌'),(2,'乾坤大挪移'),(3,'九阳真经'),(4,'九阴真经');

SELECT * FROM hero;
SELECT * FROM kongfu;
