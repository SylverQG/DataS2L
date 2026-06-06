# SQL语句介绍
## 分类
- DDL：数据定义语言，主要用于创建数据库对象表、数据库等。
    - 涉及到的关键字：CREATE、ALTER、DROP、TRUNCATE、RENAME、COMMENT、SET、SHOW、DESCRIBE
- DML：数据操作语言，主要用于操作数据库中的数据，如插入、更新、删除等。
    - 涉及到的关键字：INSERT、UPDATE、DELETE、TRUNCATE、COMMIT、ROLLBACK
- DCL：数据控制语言，主要用于控制数据库的访问权限，如设置用户权限、撤销权限等。
    - 涉及到的关键字：GRANT、REVOKE
- DQL：数据查询语言，主要用于查询数据库中的数据，如SELECT语句。
    - 涉及到的关键字：SELECT、FROM、WHERE、ORDER BY、GROUP BY、HAVING、LIMIT

## 通用语法
- SQL可以一行写，也可以多行写，以分号结尾。
- SQL不区分大小写，为了阅读方便，建议关键字大写，表名、字段名等小写。
- 注释：SQL语句中可以使用单引号或双引号包裹注释，注释不能嵌套，即不能在注释中包含注释。

```sql
-- 这是一个注释  或
/* 这是一个注释  */ 
```
```mysql
# 这是一个注释 仅仅在MySQL中有效
```

# 简单目录
- [01-DDL语句操作数据库](01-DDL-database.sql)
- [02-DDL语句操作表](02-DDL-table.sql)
- [03-数据类型与数据约束](03-data-type-constraint.md)
- [04-DDL语句操作字段](04-DDL-field.sql)
- [05-DML语句操作数据](05-DML-data.sql)
- [06-备份数据表](06-backup.sql)
- [07-约束](07-constraint.sql)
- [08-DQL语句前置准备](08-DQL-prepare.sql)
- [09-DQL语句查询](09-DQL-query.sql)
- [10-多表查询](10-DQL-multi-table.sql)
- [11-DCL数据控制语言](11-DCL-user.sql)
- [12-索引](12-index.sql)
- [13-视图](13-view.sql)
- [14-事务](14-transaction.sql)
- [15-存储过程与函数](15-procedure-function.sql)