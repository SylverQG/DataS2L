在 Ubuntu 上安装 PostgreSQL 可以按照以下步骤操作：

### 1. 更新软件包列表
```bash
sudo apt update
```

### 2. 安装 PostgreSQL 服务器和客户端
```bash
sudo apt install postgresql postgresql-contrib
```

### 3. 检查服务状态
```bash
sudo systemctl status postgresql
```

### 4. 切换到 postgres 用户
PostgreSQL 默认创建了一个 `postgres` 用户，需要使用该用户来管理数据库：
```bash
sudo -i -u postgres
```

### 5. 进入 PostgreSQL 命令行
```bash
psql
```

### 6. 创建新用户和数据库（可选）
```sql
-- 创建用户（替换 your_username 和 your_password）
CREATE USER your_username WITH PASSWORD 'your_password';

-- 创建数据库并指定所有者
CREATE DATABASE your_database OWNER your_username;

-- 授予用户对数据库的所有权限
GRANT ALL PRIVILEGES ON DATABASE your_database TO your_username;
```

### 7. 退出命令行
```sql
\q
```

### 8. 退出 postgres 用户
```bash
exit
```

### 配置远程访问（可选）
如果需要远程连接，需要修改配置文件：
1. 修改 `postgresql.conf`：
```bash
sudo nano /etc/postgresql/<version>/main/postgresql.conf
```
将 `listen_addresses = 'localhost'` 改为 `listen_addresses = '*'`

2. 修改 `pg_hba.conf`：
```bash
sudo nano /etc/postgresql/<version>/main/pg_hba.conf
```
添加一行：
```
host    all             all             0.0.0.0/0               md5
```

3. 重启服务：
```bash
sudo systemctl restart postgresql
```

### 连接测试
```bash
psql -h localhost -U your_username -d your_database
```

安装完成后，你就可以开始使用 PostgreSQL 数据库了。