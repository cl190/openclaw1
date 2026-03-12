<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理 - 管理员</title>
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
        
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .page-header h1 {
            color: #333;
            font-size: 28px;
        }
        
        .search-box {
            display: flex;
            gap: 10px;
        }
        
        .search-input {
            padding: 10px 15px;
            border: 2px solid #e1e5e9;
            border-radius: 5px;
            font-size: 16px;
            width: 300px;
        }
        
        .search-input:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .btn {
            padding: 10px 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: transform 0.2s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .btn:active {
            transform: translateY(0);
        }
        
        .btn-secondary {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        .btn-sm {
            padding: 5px 10px;
            font-size: 14px;
        }
        
        .users-table {
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            overflow: hidden;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        thead {
            background: #f8f9fa;
        }
        
        th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
            color: #555;
            border-bottom: 2px solid #eee;
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }
        
        tr:hover {
            background-color: #f8f9fa;
        }
        
        .status-badge {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .status-active {
            background-color: #d4edda;
            color: #155724;
        }
        
        .status-inactive {
            background-color: #fff3cd;
            color: #856404;
        }
        
        .status-locked {
            background-color: #f8d7da;
            color: #721c24;
        }
        
        .role-badge {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .role-user {
            background-color: #e3f2fd;
            color: #1565c0;
        }
        
        .role-admin {
            background-color: #f3e5f5;
            color: #7b1fa2;
        }
        
        .actions {
            display: flex;
            gap: 5px;
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: #666;
        }
        
        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 20px;
        }
        
        .back-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 8px 16px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
        }
        
        .back-btn:hover {
            background: #5a6268;
        }
        
        .alert {
            padding: 12px;
            border-radius: 5px;
            margin-bottom: 20px;
            font-size: 14px;
        }
        
        .alert-info {
            background-color: #e3f2fd;
            border: 1px solid #bbdefb;
            color: #1565c0;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="../index.jsp" class="navbar-brand">用户管理系统</a>
        <div class="navbar-menu">
            <a href="../index.jsp">首页</a>
            <a href="../profile">个人资料</a>
            <a href="users">用户管理</a>
            <a href="../logout">退出</a>
        </div>
    </nav>
    
    <div class="container">
        <div class="page-header">
            <h1>用户管理</h1>
            <div class="search-box">
                <form action="users" method="get" style="display: flex; gap: 10px;">
                    <input type="text" name="keyword" class="search-input" 
                           placeholder="搜索用户名、邮箱、姓名或手机号" value="${keyword}">
                    <button type="submit" class="btn">搜索</button>
                    <c:if test="${not empty keyword}">
                        <a href="users" class="btn btn-secondary">清除</a>
                    </c:if>
                </form>
            </div>
        </div>
        
        <c:if test="${not empty keyword}">
            <div class="alert alert-info">
                搜索关键词: "${keyword}"，找到 ${users.size()} 个用户
            </div>
        </c:if>
        
        <div class="users-table">
            <c:choose>
                <c:when test="${not empty users && users.size() > 0}">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>用户名</th>
                                <th>姓名</th>
                                <th>邮箱</th>
                                <th>角色</th>
                                <th>状态</th>
                                <th>注册时间</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="user" items="${users}">
                                <tr>
                                    <td>${user.id}</td>
                                    <td>${user.username}</td>
                                    <td>${user.fullName != null ? user.fullName : '-'}</td>
                                    <td>${user.email}</td>
                                    <td>
                                        <span class="role-badge role-${user.role.name().toLowerCase()}">
                                            ${user.role.displayName}
                                        </span>
                                    </td>
                                    <td>
                                        <span class="status-badge status-${user.status.name().toLowerCase()}">
                                            ${user.status.displayName}
                                        </span>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${user.createdAt}" pattern="yyyy-MM-dd HH:mm" />
                                    </td>
                                    <td>
                                        <div class="actions">
                                            <c:if test="${user.id != sessionScope.user.id}">
                                                <c:choose>
                                                    <c:when test="${user.status.name() == 'ACTIVE'}">
                                                        <form action="users" method="post" style="display: inline;">
                                                            <input type="hidden" name="userId" value="${user.id}">
                                                            <input type="hidden" name="action" value="deactivate">
                                                            <button type="submit" class="btn btn-sm btn-secondary">停用</button>
                                                        </form>
                                                        <form action="users" method="post" style="display: inline;">
                                                            <input type="hidden" name="userId" value="${user.id}">
                                                            <input type="hidden" name="action" value="lock">
                                                            <button type="submit" class="btn btn-sm btn-secondary">锁定</button>
                                                        </form>
                                                    </c:when>
                                                    <c:when test="${user.status.name() == 'INACTIVE'}">
                                                        <form action="users" method="post" style="display: inline;">
                                                            <input type="hidden" name="userId" value="${user.id}">
                                                            <input type="hidden" name="action" value="activate">
                                                            <button type="submit" class="btn btn-sm">激活</button>
                                                        </form>
                                                    </c:when>
                                                    <c:when test="${user.status.name() == 'LOCKED'}">
                                                        <form action="users" method="post" style="display: inline;">
                                                            <input type="hidden" name="userId" value="${user.id}">
                                                            <input type="hidden" name="action" value="activate">
                                                            <button type="submit" class="btn btn-sm">解锁</button>
                                                        </form>
                                                    </c:when>
                                                </c:choose>
                                                
                                                <form action="users" method="post" style="display: inline;">
                                                    <input type="hidden" name="userId" value="${user.id}">
                                                    <input type="hidden" name="action" value="delete">
                                                    <button type="submit" class="btn btn-sm btn-secondary" 
                                                            onclick="return confirm('确定要删除用户 ${user.username} 吗？此操作不可恢复！')">
                                                        删除
                                                    </button>
                                                </form>
                                            </c:if>
                                            <c:if test="${user.id == sessionScope.user.id}">
                                                <span style="color: #666; font-size: 14px;">当前用户</span>
                                            </c:if>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="no-data">
                        <h3>暂无用户数据</h3>
                        <p>${not empty keyword ? '没有找到匹配的用户' : '用户列表为空'}</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <a href="../index.jsp" class="back-btn">返回首页</a>
    </div>
</body>
</html>