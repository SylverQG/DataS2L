# 数据类型
常用数据类型如下：

- 整数：INT、SMALLINT、MINT、BIGINT

| Type      | Storage (Bytes) | Minimum Value Signed | Minimum Value Unsigned | Maximum Value Signed | Maximum Value Unsigned |
| --------- | --------------- | -------------------- | ---------------------- | -------------------- | ---------------------- |
| TINYINT   | 1               | -128                 | 0                      | 127                  | 255                    |
| SMALLINT  | 2               | -32768               | 0                      | 32767                | 65535                  |
| MEDIUMINT | 3               | -8388608             | 0                      | 8388607              | 16777215               |
| INT       | 4               | -2147483648          | 0                      | 2147483647           | 4294967295             |
| BIGINT    | 8               | $-2^{63}$            | 0                      | $2^{63}-1$           | $2^{64}-1$             |

- 浮点数: DECIMAL, FLOAT、DOUBLE
- 字符串：VARCHAR、CHAR、TEXT

|类型|VARCHAR|CHAR|
|----|----|----|
|长度|可变长度|固定长度|
|示例xx(5)|实际长度`abc`|用空格占满`abc  `|
- 日期时间：DATE、TIME、DATETIME

|类型|DATE|TIME|DATETIME|
|----|----|----|----|
|长度|8|3|14|
|示例|2023-01-01|12:00:00|2023-01-01 12:00:00|
|备注|YYYY-MM-DD|HH:MM:SS|YYYY-MM-DD HH:MM:SS|

- 布尔值：BOOLEAN



# 数据约束

## 常见约束
### 单表约束
- 非空约束：NOT NULL ：不能为空
- 唯一约束：UNIQUE ：唯一值，不能重复，可以为空
- 默认值约束：DEFAULT ：默认值，当字段没有指定值时，使用默认值填充
- 主键约束：PRIMARY KEY ：主键，不能为空，唯一值，建议每个表只有一个主键，名称为id，类型为unsigned int
### 多表约束
- 外键约束：FOREIGN KEY ：外键，引用其他表的主键

