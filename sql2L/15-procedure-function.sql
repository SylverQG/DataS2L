-- 存储过程与函数：一组预先编译好的SQL语句集合

/*
存储过程与函数区别：
1. 存储过程：可以有0个或多个返回值，一般用于执行操作
2. 函数：必须有且仅有一个返回值，一般用于计算并返回结果
*/

USE sql2L;

-- ---------- 1. 存储过程（PROCEDURE） ---------- --

-- 格式：
-- DELIMITER 结束符
-- CREATE PROCEDURE 存储过程名(参数列表)
-- BEGIN
--     SQL语句
-- END //
-- DELIMITER ;

-- 修改结束符（防止分号冲突）
DELIMITER //

-- 创建无参存储过程
CREATE PROCEDURE proc_get_all_product()
BEGIN
    SELECT * FROM product;
END //

DELIMITER ;

-- 调用存储过程
CALL proc_get_all_product();

-- 删除存储过程
DROP PROCEDURE IF EXISTS proc_get_all_product;


-- ---------- 2. 带参数的存储过程 ---------- --

DELIMITER //

-- IN：输入参数（默认）
CREATE PROCEDURE proc_get_product_by_id(IN pid INT)
BEGIN
    SELECT * FROM product WHERE pid = pid;
END //

-- OUT：输出参数
CREATE PROCEDURE proc_get_product_count(OUT total INT)
BEGIN
    SELECT COUNT(*) INTO total FROM product;
END //

-- INOUT：输入输出参数
CREATE PROCEDURE proc_swap(INOUT a INT, INOUT b INT)
BEGIN
    DECLARE temp INT;
    SET temp = a;
    SET a = b;
    SET b = temp;
END //

DELIMITER ;

-- 调用带输入参数的存储过程
CALL proc_get_product_by_id(1);

-- 调用带输出参数的存储过程
CALL proc_get_product_count(@total);
SELECT @total;

-- 调用带输入输出参数的存储过程
SET @a = 10, @b = 20;
CALL proc_swap(@a, @b);
SELECT @a, @b;


-- ---------- 3. 存储过程变量和流程控制 ---------- --

DELIMITER //

CREATE PROCEDURE proc_calculate()
BEGIN
    -- 声明变量
    DECLARE num1 INT DEFAULT 10;
    DECLARE num2 INT DEFAULT 20;
    DECLARE result INT;
    
    -- 变量赋值
    SET result = num1 + num2;
    
    -- 输出结果
    SELECT result;
    
    -- IF 判断
    IF result > 20 THEN
        SELECT '结果大于20' AS msg;
    ELSEIF result = 20 THEN
        SELECT '结果等于20' AS msg;
    ELSE
        SELECT '结果小于20' AS msg;
    END IF;
    
    -- CASE 语句
    CASE result
        WHEN 30 THEN SELECT '结果是30' AS msg;
        ELSE SELECT '结果不是30' AS msg;
    END CASE;
    
    -- 循环
    DECLARE i INT DEFAULT 1;
    DECLARE sum_total INT DEFAULT 0;
    WHILE i <= 10 DO
        SET sum_total = sum_total + i;
        SET i = i + 1;
    END WHILE;
    SELECT sum_total;
END //

DELIMITER ;

CALL proc_calculate();


-- ---------- 4. 函数（FUNCTION） ---------- --

DELIMITER //

-- 格式：
-- CREATE FUNCTION 函数名(参数列表) RETURNS 返回类型
-- BEGIN
--     RETURN 返回值;
-- END //

-- 创建函数
CREATE FUNCTION func_add(a INT, b INT) RETURNS INT
DETERMINISTIC
BEGIN
    RETURN a + b;
END //

-- 创建统计商品数量的函数
CREATE FUNCTION func_get_product_count() RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total FROM product;
    RETURN total;
END //

DELIMITER ;

-- 调用函数
SELECT func_add(10, 20);
SELECT func_get_product_count();
SELECT pname, func_get_product_count() FROM product;

-- 删除函数
DROP FUNCTION IF EXISTS func_add;


-- ---------- 5. 查看存储过程和函数 ---------- --

-- 查看所有存储过程
SHOW PROCEDURE STATUS;
SHOW PROCEDURE STATUS WHERE Db = 'sql2L';

-- 查看所有函数
SHOW FUNCTION STATUS;
SHOW FUNCTION STATUS WHERE Db = 'sql2L';

-- 查看存储过程定义
SHOW CREATE PROCEDURE proc_get_all_product;
SHOW CREATE FUNCTION func_get_product_count;


-- ---------- 6. 游标（CURSOR）---------- --

/*
游标：用于遍历查询结果集
*/

DELIMITER //

CREATE PROCEDURE proc_cursor_demo()
BEGIN
    -- 声明变量
    DECLARE done INT DEFAULT FALSE;
    DECLARE p_name VARCHAR(50);
    DECLARE p_price DOUBLE;
    
    -- 声明游标
    DECLARE cur CURSOR FOR SELECT pname, price FROM product;
    
    -- 声明NOT FOUND处理
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    -- 打开游标
    OPEN cur;
    
    -- 循环遍历
    read_loop: LOOP
        -- 读取数据
        FETCH cur INTO p_name, p_price;
        
        -- 判断是否结束
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        -- 输出数据
        SELECT p_name, p_price;
    END LOOP;
    
    -- 关闭游标
    CLOSE cur;
END //

DELIMITER ;

CALL proc_cursor_demo();


-- ---------- 7. 存储过程与函数使用场景 ---------- --

/*
使用场景：
1. 复杂业务逻辑封装
2. 减少网络传输
3. 提高性能（预编译）
4. 安全性控制
5. 批量数据处理

注意事项：
1. 调试困难
2. 可移植性差
3. 增加数据库服务器压力
4. 维护成本较高
*/
