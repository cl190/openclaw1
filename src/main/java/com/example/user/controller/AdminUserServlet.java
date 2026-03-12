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
import java.util.List;

/**
 * 管理员用户管理Servlet
 */
@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {
    
    private UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 检查用户是否登录且为管理员
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        User currentUser = (User) session.getAttribute("user");
        if (currentUser.getRole() != User.Role.ADMIN) {
            request.setAttribute("error", "权限不足，需要管理员权限");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        // 获取搜索关键字
        String keyword = request.getParameter("keyword");
        List<User> users;
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            users = userService.searchUsers(keyword.trim());
            request.setAttribute("keyword", keyword.trim());
        } else {
            users = userService.getAllUsers();
        }
        
        request.setAttribute("users", users);
        request.getRequestDispatcher("/admin/users.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 检查用户是否登录且为管理员
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        User currentUser = (User) session.getAttribute("user");
        if (currentUser.getRole() != User.Role.ADMIN) {
            request.setAttribute("error", "权限不足，需要管理员权限");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        
        String action = request.getParameter("action");
        String userIdStr = request.getParameter("userId");
        
        if (action == null || userIdStr == null) {
            response.sendRedirect(request.getContextPath() + "/admin/users");
            return;
        }
        
        try {
            int userId = Integer.parseInt(userIdStr);
            
            switch (action) {
                case "activate":
                    userService.updateUserStatus(userId, User.Status.ACTIVE);
                    break;
                case "deactivate":
                    userService.updateUserStatus(userId, User.Status.INACTIVE);
                    break;
                case "lock":
                    userService.updateUserStatus(userId, User.Status.LOCKED);
                    break;
                case "delete":
                    // 不能删除自己
                    if (userId != currentUser.getId()) {
                        userService.deleteUser(userId);
                    }
                    break;
            }
            
            response.sendRedirect(request.getContextPath() + "/admin/users");
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/users");
        }
    }
}