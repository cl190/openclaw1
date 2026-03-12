package main.java.com.example.user.dao;

import main.java.com.example.user.model.User;
import java.util.List;

/**
 * 用户数据访问接口
 */
public interface UserDAO {
    
    /**
     * 添加用户
     */
    boolean addUser(User user);
    
    /**
     * 更新用户信息
     */
    boolean updateUser(User user);
    
    /**
     * 删除用户
     */
    boolean deleteUser(int userId);
    
    /**
     * 根据ID查询用户
     */
    User getUserById(int userId);
    
    /**
     * 根据用户名查询用户
     */
    User getUserByUsername(String username);
    
    /**
     * 根据邮箱查询用户
     */
    User getUserByEmail(String email);
    
    /**
     * 验证用户登录
     */
    User validateLogin(String username, String password);
    
    /**
     * 获取所有用户
     */
    List<User> getAllUsers();
    
    /**
     * 根据条件搜索用户
     */
    List<User> searchUsers(String keyword);
    
    /**
     * 更新用户状态
     */
    boolean updateUserStatus(int userId, User.Status status);
    
    /**
     * 检查用户名是否存在
     */
    boolean isUsernameExists(String username);
    
    /**
     * 检查邮箱是否存在
     */
    boolean isEmailExists(String email);
}