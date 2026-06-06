-- DCL：数据控制语言，主要用于控制数据库的访问权限

-- ---------- 1. 用户管理 ---------- --

-- 创建用户
-- 格式：CREATE USER '用户名'@'主机名' IDENTIFIED BY '密码';
CREATE USER 'sql2l_user'@'localhost' IDENTIFIED BY 'password123';
CREATE USER 'sql2l_user'@'%' IDENTIFIED BY 'password123'; -- % 表示任意主机

-- 查看用户
SELECT user, host FROM mysql.user;

-- 修改用户密码
-- 格式：ALTER USER '用户名'@'主机名' IDENTIFIED BY '新密码';
ALTER USER 'sql2l_user'@'localhost' IDENTIFIED BY 'newpassword123';

-- 删除用户
-- 格式：DROP USER '用户名'@'主机名';
DROP USER 'sql2l_user'@'%';


-- ---------- 2. 权限管理 ---------- --

/*
常用权限：
- ALL PRIVILEGES：所有权限
- SELECT：查询
- INSERT：插入
- UPDATE：更新
- DELETE：删除
- CREATE：创建
- ALTER：修改
- DROP：删除
- INDEX：索引
- EXECUTE：执行存储过程
*/

-- 授予权限
-- 格式：GRANT 权限列表 ON 数据库.表 TO '用户名'@'主机名';
GRANT SELECT, INSERT ON sql2L.* TO 'sql2l_user'@'localhost';
GRANT ALL PRIVILEGES ON *.* TO 'sql2l_user'@'localhost'; -- 所有数据库所有表

-- 刷新权限（使权限生效）
FLUSH PRIVILEGES;

-- 查看权限
SHOW GRANTS FOR 'sql2l_user'@'localhost';

-- 撤销权限
-- 格式：REVOKE 权限列表 ON 数据库.表 FROM '用户名'@'主机名';
REVOKE INSERT ON sql2L.* FROM 'sql2l_user'@'localhost';
REVOKE ALL PRIVILEGES ON *.* FROM 'sql2l_user'@'localhost';

-- 刷新权限
FLUSH PRIVILEGES;
