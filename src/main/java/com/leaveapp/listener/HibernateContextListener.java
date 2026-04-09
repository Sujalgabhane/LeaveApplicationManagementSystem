package com.leaveapp.listener;

import com.leaveapp.HibernateUtil;
import com.leaveapp.dao.UserDao;
import com.leaveapp.entity.Admin;
import com.leaveapp.entity.User;
import com.leaveapp.entity.UserRole;
import com.leaveapp.util.PasswordUtil;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

public class HibernateContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        HibernateUtil.getSessionFactory();
        seedDefaultAdmin();
    }

    private void seedDefaultAdmin() {
        UserDao userDao = new UserDao();
        if (userDao.findByUsername("admin").isPresent()) {
            return;
        }
        User adminUser = User.builder()
                .username("admin")
                .email("admin@leaveapp.com")
                .fullName("System Administrator")
                .passwordHash(PasswordUtil.hash("Admin@123"))
                .role(UserRole.ADMIN)
                .build();
        Admin admin = Admin.builder()
                .user(adminUser)
                .department("HR & Operations")
                .build();
        adminUser.setAdminProfile(admin);
        userDao.save(adminUser);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        HibernateUtil.shutdown();
    }
}
