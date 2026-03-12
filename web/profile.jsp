<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人资料 - 用户管理系统</title>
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
            max-width: 800px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .profile-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .profile-header h1 {
            color: #333;
            font-size: 28px;
        }
        
        .profile-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            overflow: hidden;
        }
        
        .profile-tabs {
            display: flex;
            background: #f8f9fa;
            border-bottom: 1px solid #eee;
        }
        
        .tab {
            padding: 15px 30px;
            cursor: pointer;
            border-bottom: 3px solid transparent;
            transition: all 0.3s;
        }
        
        .tab.active {
            background: white;
            border-bottom-color: #667eea;
            font-weight: 500;
        }
        
        .tab-content {
            padding: 30px;
        }
        
        .tab-pane {
            display: none;
        }
        
        .tab-pane.active {
            display: block;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: 500;
        }
        
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e1e5e9;
            border-radius: 5px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        .form-control:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .form-row {
            display: flex;
            gap: 15px;
        }
        
        .form-row .form-group {
            flex: 1;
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
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .btn:active {
            transform: translateY(0);
        }
        
        .alert {
            padding: 12px;
            border-radius: 5px;
            margin-bottom: 20px;
            font-size: 14px;
        }
        
        .alert-success {
            background-color: #efe;
            border: 1px solid #cfc;
            color: #0a0;
        }
        
        .alert-danger {
            background-color: #fee;
            border: 1px solid #fcc;
            color: #c00;
        }
        
        .info-row {
            display: flex;
            padding: 15px 0;
            border-bottom: 1px solid #eee;
        }
        
        .info-label {
            width: 150px;
            font-weight: 500;
            color: #555;
        }
        
        .info-value {
            flex: 1;
            color: #333;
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
            <a href="logout">退出</a>
        </div>
    </nav>
    
    <div class="container">
        <div class="profile-header">
            <h1>个人资料</h1>
            <a href="index.jsp" class="back-btn">返回首页</a>
        </div>
        
        <c:if test="${not empty success}">
            <div class="alert alert-success">
                ${success}
            </div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                ${error}
            </div>
        </c:if>
        
        <div class="profile-card">
            <div class="profile-tabs">
                <div class="tab active" onclick="switchTab('view')">查看资料</div>
                <div class="tab" onclick="switchTab('edit')">编辑资料</div>
            </div>
            
            <div class="tab-content">
                <!-- 查看资料 -->
                <div id="view-tab" class="tab-pane active">
                    <div class="info-row">
                        <div class="info-label">用户名</div>
                        <div class="info-value">${user.username}</div>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">邮箱</div>
                        <div class="info-value">${user.email}</div>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">姓名</div>
                        <div class="info-value">${user.fullName != null ? user.fullName : '未设置'}</div>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">手机号</div>
                        <div class="info-value">${user.phone != null ? user.phone : '未设置'}</div>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">性别</div>
                        <div class="info-value">
                            <c:choose>
                                <c:when test="${user.gender != null}">
                                    ${user.gender.displayName}
                                </c:when>
                                <c:otherwise>
                                    未设置
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">出生日期</div>
                        <div class="info-value">
                            <c:choose>
                                <c:when test="${user.birthDate != null}">
                                    <fmt:formatDate value="${user.birthDate}" pattern="yyyy年MM月dd日" />
                                </c:when>
                                <c:otherwise>
                                    未设置
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">地址</div>
                        <div class="info-value">${user.address != null ? user.address : '未设置'}</div>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">用户角色</div>
                        <div class="info-value">${user.role.displayName}</div>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">账户状态</div>
                        <div class="info-value">${user.status.displayName}</div>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">注册时间</div>
                        <div class="info-value">
                            <fmt:formatDate value="${user.createdAt}" pattern="yyyy年MM月dd日 HH:mm:ss" />
                        </div>
                    </div>
                    
                    <div class="info-row" style="border-bottom: none;">
                        <div class="info-label">最后更新</div>
                        <div class="info-value">
                            <fmt:formatDate value="${user.updatedAt}" pattern="yyyy年MM月dd日 HH:mm:ss" />
                        </div>
                    </div>
                </div>
                
                <!-- 编辑资料 -->
                <div id="edit-tab" class="tab-pane">
                    <form action="profile" method="post">
                        <div class="form-group">
                            <label for="email">邮箱</label>
                            <input type="email" id="email" name="email" class="form-control" 
                                   value="${user.email}" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="fullName">姓名</label>
                            <input type="text" id="fullName" name="fullName" class="form-control" 
                                   value="${user.fullName}" placeholder="请输入真实姓名">
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="phone">手机号</label>
                                <input type="tel" id="phone" name="phone" class="form-control" 
                                       value="${user.phone}" placeholder="请输入手机号">
                            </div>
                            
                            <div class="form-group">
                                <label for="gender">性别</label>
                                <select id="gender" name="gender" class="form-control">
                                    <option value="">请选择性别</option>
                                    <option value="MALE" ${user.gender == 'MALE' ? 'selected' : ''}>男</option>
                                    <option value="FEMALE" ${user.gender == 'FEMALE' ? 'selected' : ''}>女</option>
                                    <option value="OTHER" ${user.gender == 'OTHER' ? 'selected' : ''}>其他</option>
                                </select>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="birthDate">出生日期</label>
                            <input type="date" id="birthDate" name="birthDate" class="form-control" 
                                   value="<fmt:formatDate value='${user.birthDate}' pattern='yyyy-MM-dd' />">
                        </div>
                        
                        <div class="form-group">
                            <label for="address">地址</label>
                            <input type="text" id="address" name="address" class="form-control" 
                                   value="${user.address}" placeholder="请输入地址">
                        </div>
                        
                        <button type="submit" class="btn">保存修改</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function switchTab(tabName) {
            // 更新标签状态
            document.querySelectorAll('.tab').forEach(tab => {
                tab.classList.remove('active');
            });
            event.target.classList.add('active');
            
            // 更新内容显示
            document.querySelectorAll('.tab-pane').forEach(pane => {
                pane.classList.remove('active');
            });
            document.getElementById(tabName + '-tab').classList.add('active');
        }
    </script>
</body>
</html>