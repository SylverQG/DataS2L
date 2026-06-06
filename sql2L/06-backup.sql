-- 切换到指定数据库

USE db_name;

-- 1.原始表
SELECT * FROM table_name;

-- 2.1 备份表不存在，创建备份表
CREATE TABLE IF NOT EXISTS table_name_backup SELECT * FROM table_name;

-- 2.2 备份表存在
INSERT INTO table_name_backup SELECT * FROM table_name WHERE num > 2;