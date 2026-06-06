-- 切换到指定数据库

USE db_name;

-- 增加表数据

-- 不指定字段名，默认插入所有字段，一次插入多条数据
INSERT INTO table_name VALUES (1, 'desc1'), (2, 'desc2');
-- 指定字段名，一次插入多条数据，字段名必须与表中字段名一致，其他字段使用默认值覆盖
INSERT INTO table_name (num, `desc`) VALUES (3, 'desc3'), (4, 'desc4');


-- 更新表数据

-- 更新所有字段
UPDATE table_name SET num = 100, `desc` = 'desc100' WHERE num = 1;
-- 更新满足条件的字段数据
UPDATE table_name SET `desc` = 'desc200' WHERE num = 2;

-- 删除表数据

-- 删除所有数据
DELETE FROM table_name;
-- 删除满足条件的字段数据
DELETE FROM table_name WHERE num = 3;
-- 清空表数据，删除所有数据，重置自增字段
TRUNCATE TABLE table_name;