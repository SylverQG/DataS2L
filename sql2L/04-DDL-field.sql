-- 切换到指定数据库

USE db_name;


-- 添加表字段

-- ALTER TABLE table_name ADD COLUMN column_name data_type [约束];

ALTER TABLE table_name ADD num INT NOT NULL;
ALTER TABLE table_name ADD `desc` VARCHAR(100);

-- 修改表字段

-- ALTER TABLE table_name MODIFY COLUMN column_name data_type [约束];
-- modify 如果没有约束，则使用默认值覆盖，与原始的值无关
-- change 如果有约束，则根据约束进行修改
ALTER TABLE table_name CHANGE num num_new INT NOT NULL DEFAULT 0; -- CHANGE 是mysql的专用语法，用于修改字段名和数据类型
ALTER TABLE table_name MODIFY `desc` VARCHAR(100) DEFAULT '';

-- 删除表字段

-- ALTER TABLE table_name DROP COLUMN column_name;

ALTER TABLE table_name DROP COLUMN num_new;
ALTER TABLE table_name DROP COLUMN `desc`;