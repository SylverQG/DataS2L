-- 事务：一组SQL语句组成的逻辑单元，要么全部执行成功，要么全部失败回滚

/*
事务四大特性（ACID）：
1. 原子性（Atomicity）：事务是一个不可分割的工作单元，要么全部成功，要么全部失败
2. 一致性（Consistency）：事务执行前后，数据库从一个一致性状态转换到另一个一致性状态
3. 隔离性（Isolation）：多个事务并发执行时，一个事务的执行不应影响其他事务
4. 持久性（Durability）：事务一旦提交，对数据的修改就是永久性的
*/

USE sql2L;

-- ---------- 1. 事务基本操作 ---------- --

-- 查看当前自动提交状态
SHOW VARIABLES LIKE 'autocommit';

-- 开启事务
-- 方式一：
START TRANSACTION;
-- 方式二：
BEGIN;

-- 执行SQL操作
INSERT INTO product (pname, price, category_id) VALUES ('测试商品1', 100, 'c001');
INSERT INTO product (pname, price, category_id) VALUES ('测试商品2', 200, 'c001');

-- 提交事务（使修改永久生效）
COMMIT;

-- 回滚事务（撤销所有操作）
START TRANSACTION;
INSERT INTO product (pname, price, category_id) VALUES ('要回滚的商品', 300, 'c001');
ROLLBACK; -- 回滚到事务开始前的状态


-- ---------- 2. 转账示例（经典事务场景） ---------- --

-- 创建账户表
CREATE TABLE IF NOT EXISTS account (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(20),
    balance DECIMAL(10, 2)
);

-- 插入测试数据
INSERT INTO account (name, balance) VALUES ('张三', 1000), ('李四', 1000);

-- 模拟转账：张三给李四转500元
START TRANSACTION;
-- 张三扣500
UPDATE account SET balance = balance - 500 WHERE name = '张三';
-- 李四加500
UPDATE account SET balance = balance + 500 WHERE name = '李四';
-- 提交事务
COMMIT;

-- 查看结果
SELECT * FROM account;


-- ---------- 3. 回滚点（SAVEPOINT） ---------- --

-- 清空表
TRUNCATE TABLE account;
INSERT INTO account (name, balance) VALUES ('张三', 1000), ('李四', 1000);

START TRANSACTION;
UPDATE account SET balance = balance - 100 WHERE name = '张三';
SAVEPOINT sp1; -- 设置回滚点1

UPDATE account SET balance = balance - 100 WHERE name = '张三';
SAVEPOINT sp2; -- 设置回滚点2

UPDATE account SET balance = balance - 100 WHERE name = '张三';

-- 回滚到回滚点2
ROLLBACK TO sp2;

-- 查看结果（只扣了200）
SELECT * FROM account;

-- 提交事务
COMMIT;


-- ---------- 4. 事务隔离级别 ---------- --

/*
事务隔离级别（从低到高）：
1. READ UNCOMMITTED（读未提交）：可以读到未提交的数据，会出现脏读、不可重复读、幻读
2. READ COMMITTED（读已提交）：只能读到已提交的数据，解决脏读，会出现不可重复读、幻读
3. REPEATABLE READ（可重复读）：同一事务中多次读取同一数据结果一致，解决脏读、不可重复读，会出现幻读（MySQL默认）
4. SERIALIZABLE（串行化）：最高隔离级别，完全串行执行，解决所有问题，但性能差

问题类型：
- 脏读：读到其他事务未提交的数据
- 不可重复读：同一事务中，两次读取同一数据结果不同（其他事务修改了数据）
- 幻读：同一事务中，两次查询结果条数不同（其他事务插入或删除了数据）
*/

-- 查看当前隔离级别
SELECT @@transaction_isolation;
SHOW VARIABLES LIKE 'transaction_isolation';

-- 设置隔离级别
-- 设置当前会话隔离级别
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- 设置全局隔离级别
SET GLOBAL TRANSACTION ISOLATION LEVEL REPEATABLE READ;


-- ---------- 5. 事务使用场景 ---------- --

/*
事务使用场景：
1. 转账操作
2. 订单处理
3. 库存扣减
4. 批量数据处理
5. 任何需要保证原子性的操作
*/
