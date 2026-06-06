-- 主键约束

-- 建库，切库，查表
CREATE DATABASE IF NOT EXISTS test_db;
USE test_db;
SHOW TABLES;

-- 1.建表时添加主键约束
CREATE TABLE IF NOT EXISTS test_table (
    id INT PRIMARY KEY,
    name VARCHAR(20),
    age INT
); -- 建表时添加主键约束，id字段为整数类型，且为必填项
SHOW TABLES; -- 查看所有表
DESC test_table; -- 查看表结构

INSERT INTO test_table VALUES (1, '张三', 30); -- 插入数据，id字段为必填项，不能重复
INSERT INTO test_table VALUES (2, '李四', 25); -- 插入数据，id字段为必填项，不能重复
INSERT INTO test_table VALUES (3, '王五', 35); -- 插入数据，id字段为必填项，不能重复
SELECT * FROM test_table; -- 查询所有数据

ALTER TABLE test_table DROP PRIMARY KEY; -- 删除主键约束
DESC test_table; -- 查看表结构

ALTER TABLE test_table ADD PRIMARY KEY (id); -- 添加主键约束，id字段为必填项，不能重复
ALTER TABLE test_table MODIFY id INT AUTO_INCREMENT; -- 修改id字段为自增类型
DESC test_table; -- 查看表结构

INSERT INTO test_table VALUES (4, '赵六', 40); -- 再次插入数据，id字段为自增类型，自动递增
SELECT * FROM test_table; -- 查询所有数据


-- DELETE和TRUNCATE语句
DELETE FROM test_table WHERE id = 2; -- 删除id为2的记录
SELECT * FROM test_table; -- 查询所有数据

TRUNCATE TABLE test_table; -- 清空表数据
SELECT * FROM test_table; -- 查询所有数据


-- 其他约束

SHOW TABLES; -- 查看所有表
CREATE TABLE IF NOT EXISTS employee (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(20) NOT NULL, -- 非空约束
    mobile VARCHAR(11) UNIQUE, -- 伪主键，唯一约束
    address VARCHAR(50) default '北京' -- 默认值
); -- 建表时添加主键约束，id字段为整数类型，且为必填项，mobile字段为唯一值，address字段为默认值为北京
DESC employee; -- 查看表结构

insert into employee (name, mobile) values ('张三', '13800000000'); -- 插入数据，name字段为必填项，mobile字段为唯一值，不能重复
SELECT * FROM employee; -- 查询所有数据
