package main.java.com.example.user.filter;

import main.java.com.example.user.model.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 认证过滤器
 */
//@WebFilter("/*")
public class AuthFilter implements Filter {

    // 不需要过滤的路径
    private static final String[] EXCLUDE_PATHS = {
            "/login.jsp",
            "/register.jsp",
            "/login",
            "/register",
            "/css/",
            "/js/",
            "/images/",
            "/error.jsp"
    };

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // 初始化
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        // 获取请求路径
        String path = httpRequest.getRequestURI().substring(httpRequest.getContextPath().length());

        // 处理根路径
        if (path.equals("") || path.equals("/")) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp");
            return;
        }

        // 检查是否在排除路径中
        if (isExcluded(path)) {
            chain.doFilter(request, response);
            return;
        }

        // 检查用户是否登录
        HttpSession session = httpRequest.getSession(false);
        boolean isLoggedIn = (session != null && session.getAttribute("user") != null);

        if (!isLoggedIn) {
            // 未登录，直接重定向到登录页面
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp");
            return;  // 这里确保停止继续处理
        }

        // 检查管理员权限
        if (path.startsWith("/admin/")) {
            User user = (User) session.getAttribute("user");
            // 确保user不为null且角色正确
            if (user == null || user.getRole() != main.java.com.example.user.model.User.Role.ADMIN) {
                httpRequest.setAttribute("error", "权限不足，需要管理员权限");
                httpRequest.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }
        }

        // 继续处理请求
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // 清理
    }

    /**
     * 检查路径是否在排除列表中
     */
    private boolean isExcluded(String path) {
        // 确保空路径也被处理
        if (path == null || path.isEmpty()) {
            return false;
        }

        for (String excludePath : EXCLUDE_PATHS) {
            if (path.startsWith(excludePath)) {
                return true;
            }
        }
        return false;
    }
}