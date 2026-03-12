# 用户管理系统 - 部署指南

## 环境要求

1. **Java**: JDK 8 或更高版本
2. **MySQL**: 5.7 或更高版本
3. **Tomcat**: 9.x
4. **IDE**: IntelliJ IDEA（推荐）或 Eclipse

## 数据库设置

### 1. 创建数据库
```sql
-- 登录MySQL
mysql -u root -p

-- 执行SQL脚本
source D:/idea/ma/open1/sql/create_database.sql
```

或者手动创建：
```sql
CREATE DATABASE user_management DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE user_management;

-- 然后执行create_database.sql中的表创建和初始化数据部分
```

### 2. 修改数据库配置
编辑 `src/main/resources/db.properties`：
```properties
db.driver=com.mysql.cj.jdbc.Driver
db.url=jdbc:mysql://localhost:3306/user_management?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai&useSSL=false
db.username=root      # 修改为你的MySQL用户名
db.password=root      # 修改为你的MySQL密码
```

## 项目配置

### 1. 添加依赖库
在IDEA中，需要添加以下依赖：
1. **Servlet API**: Tomcat自带的servlet-api.jar
2. **JSTL**: 下载jstl-1.2.jar并添加到WEB-INF/lib目录
3. **MySQL Connector**: 下载mysql-connector-java-8.0.x.jar并添加到WEB-INF/lib目录

### 2. 创建lib目录
```bash
mkdir "D:\idea\ma\open1\web\WEB-INF\lib"
```

将以下jar文件复制到lib目录：
- jstl-1.2.jar
- mysql-connector-java-8.0.33.jar（或你下载的版本）

### 3. 配置Tomcat
1. 在IDEA中：Run → Edit Configurations
2. 点击"+" → Tomcat Server → Local
3. 配置Tomcat安装目录
4. 在Deployment选项卡中添加Artifact
5. Application context设置为 `/user-management` 或留空

## 运行项目

### 1. 编译项目
```bash
# 在IDEA中直接运行，或使用Maven：
mvn clean compile
```

### 2. 部署到Tomcat
- 在IDEA中点击运行按钮
- 或手动将项目部署到Tomcat的webapps目录

### 3. 访问应用
打开浏览器访问：`http://localhost:8080/user-management/`

## 测试账号

系统已经预置了两个测试账号：

### 管理员账号
- **用户名**: admin
- **密码**: admin123
- **权限**: 管理员（可以管理所有用户）

### 普通用户账号
- **用户名**: testuser
- **密码**: user123
- **权限**: 普通用户

## 功能说明

### 1. 用户功能
- **注册**: 新用户注册
- **登录**: 用户登录
- **个人资料**: 查看和修改个人信息
- **注销**: 退出登录

### 2. 管理员功能
- **用户管理**: 查看所有用户
- **搜索用户**: 按用户名、邮箱、姓名搜索
- **用户状态管理**: 激活/停用/锁定用户
- **删除用户**: 删除用户账户

## 项目结构

```
open1/
├── src/main/java/com/example/user/
│   ├── model/          # 实体类
│   ├── dao/           # 数据访问层
│   ├── service/       # 业务逻辑层
│   ├── controller/    # Servlet控制器
│   ├── util/         # 工具类
│   └── filter/       # 过滤器
├── web/
│   ├── WEB-INF/
│   │   ├── web.xml    # 配置文件
│   │   └── lib/       # 依赖库
│   ├── admin/         # 管理员页面
│   ├── css/          # 样式文件（可选）
│   ├── js/           # JavaScript文件（可选）
│   ├── login.jsp     # 登录页面
│   ├── register.jsp  # 注册页面
│   ├── index.jsp     # 首页
│   ├── profile.jsp   # 个人资料页面
│   └── error.jsp     # 错误页面
├── sql/
│   └── create_database.sql  # 数据库脚本
└── DEPLOYMENT.md     # 本文件
```

## 故障排除

### 1. 数据库连接失败
- 检查MySQL服务是否运行
- 检查db.properties中的用户名和密码
- 检查数据库名是否正确

### 2. 页面访问404
- 检查Tomcat是否正常启动
- 检查应用上下文路径
- 检查web.xml配置

### 3. 登录失败
- 检查数据库中的密码哈希是否正确
- 检查PasswordUtil中的哈希算法
- 查看Tomcat日志中的错误信息

### 4. 中文乱码
- 确保数据库使用utf8mb4编码
- 检查JSP页面的字符集设置
- 检查Tomcat的URI编码设置

## 开发说明

### 密码加密
当前使用简单的哈希加密（仅用于演示）：
```java
// 生成哈希：hash_ + password.hashCode()
// 验证：比较哈希值是否相等
```

实际项目中应使用更安全的加密方式，如BCrypt：
```java
// 建议使用Spring Security的BCryptPasswordEncoder
String encodedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
boolean matches = BCrypt.checkpw(inputPassword, storedPassword);
```

### 扩展功能建议
1. 添加密码重置功能
2. 添加邮箱验证
3. 添加用户头像上传
4. 添加用户日志记录
5. 添加权限细分（多个角色）
6. 添加API接口

## 技术支持

如有问题，请检查：
1. Tomcat日志：`catalina.out` 或 IDEA控制台
2. 数据库错误日志
3. 浏览器开发者工具控制台