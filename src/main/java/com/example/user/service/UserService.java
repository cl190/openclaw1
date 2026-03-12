package main.java.com.example.user.service;

import main.java.com.example.user.model.User;
import java.util.List;

/**
 * 用户服务接口
 */
public interface UserService {
    
    /**
     * 用户注册
     */
    boolean register(User user);
    
    /**
     * 用户登录
     */
    User login(String username, String password);
    
    /**
     * 更新用户信息
     */
    boolean updateProfile(User user);
    
    /**
     * 修改密码
     */
    boolean changePassword(int userId, String oldPassword, String newPassword);
    
    /**
     * 获取用户信息
     */
    User getUserInfo(int userId);
    
    /**
     * 获取所有用户（管理员）
     */
    List<User> getAllUsers();
    
    /**
     * 搜索用户（管理员）
     */
    List<User> searchUsers(String keyword);
    
    /**
     * 更新用户状态（管理员）
     */
    boolean updateUserStatus(int userId, User.Status status);
    
    /**
     * 删除用户（管理员）
     */
    boolean deleteUser(int userId);
    
    /**
     * 检查用户名是否可用
     */
    boolean isUsernameAvailable(String username);
    
    /**
     * 检查邮箱是否可用
     */
    boolean isEmailAvailable(String email);
}