在 Ubuntu 上安装 MySQL，可以按照以下步骤操作：

## 1. 更新软件包列表

```bash
sudo apt update
```

## 2. 安装 MySQL 服务器

```bash
sudo apt install mysql-server
```

## 3. 启动 MySQL 服务

```bash
sudo systemctl start mysql
sudo systemctl enable mysql
```

## 4. 安全配置（推荐）

运行安全脚本进行初始设置：

```bash
sudo mysql_secure_installation
```

这会提示你：
- 设置 root 密码
- 移除匿名用户
- 禁用 root 远程登录
- 删除测试数据库
- 重新加载权限表

## 5. 登录 MySQL

```bash
sudo mysql
```

或者如果设置了密码：

```bash
mysql -u root -p
```

## 6. 检查 MySQL 版本

```bash
mysql --version
```

---

**提示：**
- MySQL 服务默认运行在端口 `3306`
- 配置文件位于 `/etc/mysql/mysql.conf.d/mysqld.cnf`
- 日志文件位于 `/var/log/mysql/`

如果需要远程访问，别忘了开放防火墙端口：
```bash
sudo ufw allow 3306
```