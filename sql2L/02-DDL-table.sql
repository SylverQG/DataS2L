-- 切换数据库

USE sql2L;

-- 查看

-- 显示所有表
SHOW TABLES;
-- 查看指定表的字段信息
DESCRIBE table_example; -- 查看表 table_example 的字段信息
DESC table_example; -- 查看表 table_example 的字段信息

SHOW CREATE TABLE table_example; -- 查看创建表的SQL语句

-- 创建表 

-- 创建表 table_example
CREATE TABLE IF NOT EXISTS table_example (
    -- 字段名 字段类型 [约束],
    id INT AUTO_INCREMENT PRIMARY KEY,  -- 编号，主键，自增
    name VARCHAR(255),                  -- 姓名，字符串类型
    age INT                             -- 年龄，整数类型
);

-- 修改

-- 修改表名
RENAME TABLE table_example TO table_example_new;

-- 修改表字段
ALTER TABLE table_example_new
    ADD COLUMN email VARCHAR(256),
    age INT DEFAULT 0;

-- 删除表
DROP TABLE IF EXISTS table_example_new;


