-- 创建

-- 创建数据库
CREATE DATABASE sql2L;
-- 当数据库不存在时，创建数据库
CREATE DATABASE IF NOT EXISTS sql2L;
-- 创建数据库并制定字符集
CREATE DATABASE IF NOT EXISTS sql2L CHARACTER SET utf8mb4;
-- 创建数据库并制定排序规则
CREATE DATABASE IF NOT EXISTS sql2L COLLATE utf8mb4_unicode_ci;


-- 查看

-- 显示所有数据库
SHOW DATABASES;
-- 使用指定数据库
USE sql2L;

-- 查看当前数据库
SELECT DATABASE();


-- 删除

-- !! 注意：删除数据库时，会删除数据库中的所有表，不能回滚。

-- 删除数据库
DROP DATABASE sql2L;


-- 修改

-- 修改数据库字符集
ALTER DATABASE sql2L CHARACTER SET utf8mb4;
-- 修改数据库排序规则
ALTER DATABASE sql2L COLLATE utf8mb4_unicode_ci;