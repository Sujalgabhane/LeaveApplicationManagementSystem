package com.leaveapp.dao;

import com.leaveapp.HibernateUtil;
import com.leaveapp.entity.User;
import com.leaveapp.entity.UserRole;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;
import java.util.Optional;

public class UserDao {

    public User save(User user) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.save(user);
            tx.commit();
            return user;
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    public void update(User user) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.merge(user);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    public Optional<User> findById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return Optional.ofNullable(session.get(User.class, id));
        }
    }

    public Optional<User> findByUsername(String username) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<User> q = session.createQuery(
                    "FROM User u WHERE u.username = :u", User.class);
            q.setParameter("u", username);
            return q.uniqueResultOptional();
        }
    }

    public Optional<User> findByEmail(String email) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<User> q = session.createQuery(
                    "FROM User u WHERE u.email = :e", User.class);
            q.setParameter("e", email);
            return q.uniqueResultOptional();
        }
    }

    @SuppressWarnings("unchecked")
    public List<User> findAllUsersHql() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<User> q = session.createQuery(
                    "FROM User u ORDER BY u.createdAt DESC", User.class);
            return q.list();
        }
    }

    @SuppressWarnings("unchecked")
    public List<User> searchUsersByNameHql(String searchTerm) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String like = "%" + searchTerm.toLowerCase() + "%";
            Query<User> q = session.createQuery(
                    "FROM User u WHERE LOWER(u.fullName) LIKE :s OR LOWER(u.username) LIKE :s ORDER BY u.fullName",
                    User.class);
            q.setParameter("s", like);
            return q.list();
        }
    }

    public long countByRole(UserRole role) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> q = session.createQuery(
                    "SELECT COUNT(u.id) FROM User u WHERE u.role = :r", Long.class);
            q.setParameter("r", role);
            return q.uniqueResult();
        }
    }

    public long countAllHql() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> q = session.createQuery("SELECT COUNT(u.id) FROM User u", Long.class);
            return q.uniqueResult();
        }
    }
}
