package main.java.com.example.user.controller;

import main.java.com.example.user.model.User;
import main.java.com.example.user.service.UserService;
import main.java.com.example.user.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;

/**
 * 用户资料Servlet
 */
@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    
    private UserService userService = new UserServiceImpl();
    private SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 检查用户是否登录
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        // 获取当前用户信息
        User currentUser = (User) session.getAttribute("user");
        User user = userService.getUserInfo(currentUser.getId());
        
        if (user != null) {
            request.setAttribute("user", user);
        }
        
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 检查用户是否登录
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        User currentUser = (User) session.getAttribute("user");
        
        // 获取表单数据
        String email = request.getParameter("email");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String gender = request.getParameter("gender");
        String birthDateStr = request.getParameter("birthDate");
        
        // 创建用户对象
        User user = new User();
        user.setId(currentUser.getId());
        user.setEmail(email != null ? email.trim() : null);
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
        
        // 更新用户信息
        boolean success = userService.updateProfile(user);
        
        if (success) {
            // 更新session中的用户信息
            User updatedUser = userService.getUserInfo(currentUser.getId());
            session.setAttribute("user", updatedUser);
            
            request.setAttribute("success", "资料更新成功");
            request.setAttribute("user", updatedUser);
        } else {
            request.setAttribute("error", "资料更新失败，邮箱可能已被使用");
            request.setAttribute("user", user);
        }
        
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }
}