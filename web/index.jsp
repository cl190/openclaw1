<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理系统 - 首页</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
            color: #333;
        }
        
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .navbar-brand {
            font-size: 24px;
            font-weight: bold;
            text-decoration: none;
            color: white;
        }
        
        .navbar-menu {
            display: flex;
            gap: 20px;
            align-items: center;
        }
        
        .navbar-menu a {
            color: white;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 5px;
            transition: background-color 0.3s;
        }
        
        .navbar-menu a:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .user-avatar {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 18px;
        }
        
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .welcome-section {
            background: white;
            border-radius: 10px;
            padding: 40px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }
        
        .welcome-section h1 {
            color: #333;
            margin-bottom: 10px;
            font-size: 32px;
        }
        
        .welcome-section p {
            color: #666;
            font-size: 16px;
            line-height: 1.6;
        }
        
        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s;
        }
        
        .card:hover {
            transform: translateY(-5px);
        }
        
        .card h3 {
            color: #333;
            margin-bottom: 15px;
            font-size: 20px;
        }
        
        .card p {
            color: #666;
            margin-bottom: 20px;
            line-height: 1.5;
        }
        
        .btn {
            display: inline-block;
            padding: 10px 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: 500;
            transition: transform 0.2s;
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .btn-secondary {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        .user-stats {
            display: flex;
            gap: 20px;
            margin-top: 20px;
        }
        
        .stat-item {
            flex: 1;
            text-align: center;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 8px;
        }
        
        .stat-value {
            font-size: 24px;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 5px;
        }
        
        .stat-label {
            font-size: 14px;
            color: #666;
        }
        
        .admin-only {
            border-left: 4px solid #f5576c;
        }
        
        .footer {
            text-align: center;
            padding: 20px;
            color: #666;
            font-size: 14px;
            margin-top: 50px;
            border-top: 1px solid #eee;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="index.jsp" class="navbar-brand">用户管理系统</a>
        <div class="navbar-menu">
            <a href="index.jsp">首页</a>
            <a href="profile">个人资料</a>
            <c:if test="${sessionScope.user.role == 'ADMIN'}">
                <a href="admin/users">用户管理</a>
            </c:if>
            <div class="user-info">
                <div class="user-avatar">
                    ${sessionScope.username.charAt(0)}
                </div>
                <span>${sessionScope.username}</span>
                <a href="logout">退出</a>
            </div>
        </div>
    </nav>
    
    <div class="container">
        <div class="welcome-section">
            <h1>欢迎回来，${sessionScope.user.fullName != null ? sessionScope.user.fullName : sessionScope.username}！</h1>
            <p>这是您的用户管理面板，您可以在这里管理个人信息和（如果是管理员）管理其他用户。</p>
            
            <div class="user-stats">
                <div class="stat-item">
                    <div class="stat-value">${sessionScope.user.role == 'ADMIN' ? '管理员' : '普通用户'}</div>
                    <div class="stat-label">用户角色</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value">${sessionScope.user.status.displayName}</div>
                    <div class="stat-label">账户状态</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value">
                        <c:choose>
                            <c:when test="${sessionScope.user.gender != null}">
                                ${sessionScope.user.gender.displayName}
                            </c:when>
                            <c:otherwise>
                                未设置
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="stat-label">性别</div>
                </div>
            </div>
        </div>
        
        <div class="dashboard">
            <div class="card">
                <h3>个人资料管理</h3>
                <p>查看和修改您的个人信息，包括姓名、联系方式、地址等。</p>
                <a href="profile" class="btn">管理个人资料</a>
            </div>
            
            <c:if test="${sessionScope.user.role == 'ADMIN'}">
                <div class="card admin-only">
                    <h3>用户管理</h3>
                    <p>作为管理员，您可以查看所有用户信息、搜索用户、修改用户状态等。</p>
                    <a href="admin/users" class="btn btn-secondary">管理用户</a>
                </div>
            </c:if>
            
            <div class="card">
                <h3>账户安全</h3>
                <p>建议定期修改密码以确保账户安全。</p>
                <p style="font-size: 14px; color: #888; margin-top: 10px;">
                    当前系统使用简单哈希加密，实际项目中建议使用更安全的加密方式。
                </p>
            </div>
        </div>
    </div>
    
    <div class="footer">
        <p>用户管理系统 &copy; 2026 | 基于 Java Web + MySQL 开发</p>
        <p style="margin-top: 5px; font-size: 12px;">
            开发环境：IDEA + Tomcat 9 + MySQL
        </p>
    </div>
</body>
</html>