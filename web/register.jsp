<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户注册 - 用户管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        
        .container {
            width: 100%;
            max-width: 500px;
            padding: 20px;
        }
        
        .register-box {
            background: white;
            border-radius: 10px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            padding: 40px;
        }
        
        .register-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .register-header h1 {
            color: #333;
            font-size: 28px;
            margin-bottom: 10px;
        }
        
        .register-header p {
            color: #666;
            font-size: 14px;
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
            border-color: #f5576c;
        }
        
        .form-row {
            display: flex;
            gap: 15px;
        }
        
        .form-row .form-group {
            flex: 1;
        }
        
        .btn {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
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
        
        .alert-danger {
            background-color: #fee;
            border: 1px solid #fcc;
            color: #c00;
        }
        
        .register-footer {
            text-align: center;
            margin-top: 20px;
            color: #666;
        }
        
        .register-footer a {
            color: #f5576c;
            text-decoration: none;
            font-weight: 500;
        }
        
        .register-footer a:hover {
            text-decoration: underline;
        }
        
        .required::after {
            content: " *";
            color: #f5576c;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="register-box">
            <div class="register-header">
                <h1>用户注册</h1>
                <p>创建您的用户账户</p>
            </div>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger">
                    ${error}
                </div>
            </c:if>
            
            <form action="register" method="post">
                <div class="form-row">
                    <div class="form-group">
                        <label for="username" class="required">用户名</label>
                        <input type="text" id="username" name="username" class="form-control" 
                               placeholder="请输入用户名" value="${username}" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email" class="required">邮箱</label>
                        <input type="email" id="email" name="email" class="form-control" 
                               placeholder="请输入邮箱" value="${email}" required>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="password" class="required">密码</label>
                        <input type="password" id="password" name="password" class="form-control" 
                               placeholder="请输入密码（至少6位）" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="confirmPassword" class="required">确认密码</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" 
                               placeholder="请再次输入密码" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="fullName">姓名</label>
                    <input type="text" id="fullName" name="fullName" class="form-control" 
                           placeholder="请输入真实姓名" value="${fullName}">
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="phone">手机号</label>
                        <input type="tel" id="phone" name="phone" class="form-control" 
                               placeholder="请输入手机号" value="${phone}">
                    </div>
                    
                    <div class="form-group">
                        <label for="gender">性别</label>
                        <select id="gender" name="gender" class="form-control">
                            <option value="">请选择性别</option>
                            <option value="MALE" ${gender == 'MALE' ? 'selected' : ''}>男</option>
                            <option value="FEMALE" ${gender == 'FEMALE' ? 'selected' : ''}>女</option>
                            <option value="OTHER" ${gender == 'OTHER' ? 'selected' : ''}>其他</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="birthDate">出生日期</label>
                    <input type="date" id="birthDate" name="birthDate" class="form-control" 
                           value="${birthDate}">
                </div>
                
                <div class="form-group">
                    <label for="address">地址</label>
                    <input type="text" id="address" name="address" class="form-control" 
                           placeholder="请输入地址" value="${address}">
                </div>
                
                <button type="submit" class="btn">注册</button>
            </form>
            
            <div class="register-footer">
                <p>已有账号？ <a href="login.jsp">立即登录</a></p>
            </div>
        </div>
    </div>
</body>
</html>