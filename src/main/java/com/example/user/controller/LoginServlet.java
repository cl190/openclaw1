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

/**
 * 登录Servlet
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    private UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 如果已登录，重定向到首页
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }
        
        // 显示登录页面
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // 验证输入
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "用户名和密码不能为空");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }
        
        // 验证登录
        User user = userService.login(username, password);
        
        if (user != null) {
            // 检查用户状态
            if (user.getStatus() == User.Status.LOCKED) {
                request.setAttribute("error", "账户已被锁定，请联系管理员");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
                return;
            }
            
            if (user.getStatus() == User.Status.INACTIVE) {
                request.setAttribute("error", "账户未激活，请联系管理员");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
                return;
            }
            
            // 登录成功，创建session
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("username", user.getUsername());
            session.setAttribute("role", user.getRole().name());
            
            // 设置session超时时间（30分钟）
            session.setMaxInactiveInterval(30 * 60);
            
            // 重定向到首页
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            
        } else {
            // 登录失败
            request.setAttribute("error", "用户名或密码错误");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}