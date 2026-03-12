package main.java.com.example.user.service.impl;

import main.java.com.example.user.dao.UserDAO;
import main.java.com.example.user.dao.impl.UserDAOImpl;
import main.java.com.example.user.model.User;
import main.java.com.example.user.service.UserService;
import main.java.com.example.user.util.PasswordUtil;

import java.util.List;

/**
 * UserService实现类
 */
public class UserServiceImpl implements UserService {
    
    private UserDAO userDAO = new UserDAOImpl();

    @Override
    public boolean register(User user) {
        // 验证用户名是否已存在
        if (userDAO.isUsernameExists(user.getUsername())) {
            return false;
        }
        
        // 验证邮箱是否已存在
        if (userDAO.isEmailExists(user.getEmail())) {
            return false;
        }
        
        // 设置默认角色和状态
        if (user.getRole() == null) {
            user.setRole(User.Role.USER);
        }
        if (user.getStatus() == null) {
            user.setStatus(User.Status.ACTIVE);
        }
        
        return userDAO.addUser(user);
    }

    @Override
    public User login(String username, String password) {
        return userDAO.validateLogin(username, password);
    }

    @Override
    public boolean updateProfile(User user) {
        // 获取原始用户信息
        User originalUser = userDAO.getUserById(user.getId());
        if (originalUser == null) {
            return false;
        }
        
        // 检查邮箱是否被其他用户使用
        if (!originalUser.getEmail().equals(user.getEmail()) && 
            userDAO.isEmailExists(user.getEmail())) {
            return false;
        }
        
        // 保留原始密码
        user.setPassword(originalUser.getPassword());
        
        return userDAO.updateUser(user);
    }

    @Override
    public boolean changePassword(int userId, String oldPassword, String newPassword) {
        User user = userDAO.getUserById(userId);
        if (user == null) {
            return false;
        }
        
        // 验证旧密码
        if (!PasswordUtil.verifySimple(oldPassword, user.getPassword())) {
            return false;
        }
        
        // 更新密码
        user.setPassword(newPassword);
        return userDAO.updateUser(user);
    }

    @Override
    public User getUserInfo(int userId) {
        return userDAO.getUserById(userId);
    }

    @Override
    public List<User> getAllUsers() {
        return userDAO.getAllUsers();
    }

    @Override
    public List<User> searchUsers(String keyword) {
        return userDAO.searchUsers(keyword);
    }

    @Override
    public boolean updateUserStatus(int userId, User.Status status) {
        return userDAO.updateUserStatus(userId, status);
    }

    @Override
    public boolean deleteUser(int userId) {
        return userDAO.deleteUser(userId);
    }

    @Override
    public boolean isUsernameAvailable(String username) {
        return !userDAO.isUsernameExists(username);
    }

    @Override
    public boolean isEmailAvailable(String email) {
        return !userDAO.isEmailExists(email);
    }
}