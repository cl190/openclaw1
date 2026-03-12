# 用户管理系统

基于 Java Web + MySQL 的用户登录注册系统，包含用户信息修改和管理员用户管理功能。

## 功能特性

### 用户功能
- ✅ 用户注册
- ✅ 用户登录/注销
- ✅ 个人资料查看和修改
- ✅ 密码加密存储

### 管理员功能
- ✅ 查看所有用户列表
- ✅ 搜索用户（按用户名、邮箱、姓名、手机号）
- ✅ 管理用户状态（激活/停用/锁定）
- ✅ 删除用户

### 安全特性
- ✅ 会话管理
- ✅ 权限控制（普通用户/管理员）
- ✅ 登录验证
- ✅ 密码加密

## 技术栈

- **后端**: Java Servlet, JSP, JDBC
- **前端**: HTML5, CSS3, JavaScript, JSTL
- **数据库**: MySQL 5.7+
- **服务器**: Tomcat 9.x
- **开发工具**: IntelliJ IDEA

## 快速开始

### 1. 环境准备
- 安装 JDK 8+
- 安装 MySQL 5.7+
- 安装 Tomcat 9.x
- 安装 IntelliJ IDEA

### 2. 数据库设置
```sql
-- 创建数据库
mysql -u root -p < sql/create_database.sql
```

### 3. 配置数据库连接
编辑 `src/main/resources/db.properties`：
```properties
db.username=your_username
db.password=your_password
```

### 4. 添加依赖库
将以下jar文件复制到 `web/WEB-INF/lib/`：
- jstl-1.2.jar
- mysql-connector-java-8.0.x.jar

### 5. 运行项目
1. 在IDEA中配置Tomcat服务器
2. 部署项目
3. 启动Tomcat
4. 访问 http://localhost:8080/

## 测试账号

### 管理员
- **用户名**: admin
- **密码**: admin123

### 普通用户
- **用户名**: testuser
- **密码**: user123

## 项目结构

```
src/main/java/com/example/user/
├── model/          # 实体类（User）
├── dao/           # 数据访问层
├── service/       # 业务逻辑层
├── controller/    # Servlet控制器
├── util/         # 工具类
└── filter/       # 过滤器

web/
├── WEB-INF/
│   ├── web.xml    # 配置文件
│   └── lib/       # 依赖库
├── admin/         # 管理员页面
├── login.jsp     # 登录页面
├── register.jsp  # 注册页面
├── index.jsp     # 首页
├── profile.jsp   # 个人资料
└── error.jsp     # 错误页面
```

## 部署说明

详细部署步骤请参考 [DEPLOYMENT.md](DEPLOYMENT.md)

## 开发说明

### 密码加密
当前使用简单的哈希加密用于演示：
```java
// 生成: hash_ + password.hashCode()
// 验证: 比较哈希值
```

实际项目中建议使用BCrypt等更安全的加密方式。

### 扩展建议
1. 添加邮箱验证
2. 添加密码重置功能
3. 添加用户头像上传
4. 添加操作日志
5. 添加REST API接口

## 许可证

本项目仅供学习使用，遵循 MIT 许可证。

## 联系

如有问题或建议，请提交Issue或联系开发者。