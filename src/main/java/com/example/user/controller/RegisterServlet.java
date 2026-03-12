package main.java.com.example.user.controller;

import main.java.com.example.user.model.User;
import main.java.com.example.user.service.UserService;
import main.java.com.example.user.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;

/**
 * 注册Servlet
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    
    private UserService userService = new UserServiceImpl();
    private SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 如果已登录，重定向到首页
        if (request.getSession(false) != null && 
            request.getSession().getAttribute("user") != null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }
        
        // 显示注册页面
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 获取表单数据
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String email = request.getParameter("email");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String gender = request.getParameter("gender");
        String birthDateStr = request.getParameter("birthDate");
        
        // 验证必填字段
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "用户名、密码和邮箱为必填项");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // 验证密码确认
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "两次输入的密码不一致");
            request.setAttribute("username", username);
            request.setAttribute("email", email);
            request.setAttribute("fullName", fullName);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // 验证密码强度（简单验证）
        if (password.length() < 6) {
            request.setAttribute("error", "密码长度至少6位");
            request.setAttribute("username", username);
            request.setAttribute("email", email);
            request.setAttribute("fullName", fullName);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // 创建用户对象
        User user = new User();
        user.setUsername(username.trim());
        user.setPassword(password);
        user.setEmail(email.trim());
        user.setFullName(fullName != null ? fullName.trim() : null);
        user.setPhone(phone != null ? phone.trim() : null);
        user.setAddress(address != null ? address.trim() : null);
        
        // 设置性别
        if (gender != null && !gender.trim().isEmpty()) {
            try {
                user.setGender(User.Gender.valueOf(gender.toUpperCase()));
            } catch (IllegalArgumentException e) {
                // 使用默认值
            }
        }
        
        // 设置出生日期
        if (birthDateStr != null && !birthDateStr.trim().isEmpty()) {
            try {
                user.setBirthDate(dateFormat.parse(birthDateStr.trim()));
            } catch (ParseException e) {
                // 日期格式错误，忽略
            }
        }
        
        // 注册用户
        boolean success = userService.register(user);
        
        if (success) {
            // 注册成功，跳转到登录页面
            request.setAttribute("success", "注册成功，请登录");
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        } else {
            // 注册失败
            String errorMsg = "注册失败";
            if (!userService.isUsernameAvailable(username)) {
                errorMsg = "用户名已存在";
            } else if (!userService.isEmailAvailable(email)) {
                errorMsg = "邮箱已被注册";
            }
            
            request.setAttribute("error", errorMsg);
            request.setAttribute("username", username);
            request.setAttribute("email", email);
            request.setAttribute("fullName", fullName);
            request.setAttribute("phone", phone);
            request.setAttribute("address", address);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}