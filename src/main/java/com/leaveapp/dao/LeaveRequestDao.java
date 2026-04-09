package com.leaveapp.dao;

import com.leaveapp.HibernateUtil;
import com.leaveapp.entity.LeaveRequest;
import com.leaveapp.entity.LeaveStatus;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;
import java.util.Optional;

public class LeaveRequestDao {

    public LeaveRequest save(LeaveRequest leaveRequest) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.save(leaveRequest);
            tx.commit();
            return leaveRequest;
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    public void update(LeaveRequest leaveRequest) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.merge(leaveRequest);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    public Optional<LeaveRequest> findById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return Optional.ofNullable(session.get(LeaveRequest.class, id));
        }
    }

    public Optional<LeaveRequest> findByIdWithUser(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<LeaveRequest> q = session.createQuery(
                    "SELECT lr FROM LeaveRequest lr JOIN FETCH lr.user WHERE lr.id = :id",
                    LeaveRequest.class);
            q.setParameter("id", id);
            return q.uniqueResultOptional();
        }
    }

    @SuppressWarnings("unchecked")
    public List<LeaveRequest> findByUserIdHql(Long userId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<LeaveRequest> q = session.createQuery(
                    "FROM LeaveRequest lr WHERE lr.user.id = :uid ORDER BY lr.submittedAt DESC",
                    LeaveRequest.class);
            q.setParameter("uid", userId);
            return q.list();
        }
    }

    @SuppressWarnings("unchecked")
    public List<LeaveRequest> findByUserIdAndStatusHql(Long userId, LeaveStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<LeaveRequest> q = session.createQuery(
                    "FROM LeaveRequest lr WHERE lr.user.id = :uid AND lr.status = :st ORDER BY lr.submittedAt DESC",
                    LeaveRequest.class);
            q.setParameter("uid", userId);
            q.setParameter("st", status);
            return q.list();
        }
    }

    @SuppressWarnings("unchecked")
    public List<LeaveRequest> findAllWithUsersHql() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<LeaveRequest> q = session.createQuery(
                    "SELECT DISTINCT lr FROM LeaveRequest lr JOIN FETCH lr.user ORDER BY lr.submittedAt DESC",
                    LeaveRequest.class);
            return q.list();
        }
    }

    @SuppressWarnings("unchecked")
    public List<LeaveRequest> findAllByStatusHql(LeaveStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<LeaveRequest> q = session.createQuery(
                    "SELECT DISTINCT lr FROM LeaveRequest lr JOIN FETCH lr.user WHERE lr.status = :st ORDER BY lr.submittedAt DESC",
                    LeaveRequest.class);
            q.setParameter("st", status);
            return q.list();
        }
    }

    @SuppressWarnings("unchecked")
    public List<LeaveRequest> findAllForUserSearchHql(String userNamePart) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String like = "%" + userNamePart.toLowerCase() + "%";
            Query<LeaveRequest> q = session.createQuery(
                    "SELECT DISTINCT lr FROM LeaveRequest lr JOIN FETCH lr.user u "
                            + "WHERE LOWER(u.fullName) LIKE :p OR LOWER(u.username) LIKE :p "
                            + "ORDER BY lr.submittedAt DESC",
                    LeaveRequest.class);
            q.setParameter("p", like);
            return q.list();
        }
    }

    @SuppressWarnings("unchecked")
    public List<LeaveRequest> findByStatusAndUserSearchHql(LeaveStatus status, String userNamePart) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String like = "%" + userNamePart.toLowerCase() + "%";
            Query<LeaveRequest> q = session.createQuery(
                    "SELECT DISTINCT lr FROM LeaveRequest lr JOIN FETCH lr.user u "
                            + "WHERE lr.status = :st AND (LOWER(u.fullName) LIKE :p OR LOWER(u.username) LIKE :p) "
                            + "ORDER BY lr.submittedAt DESC",
                    LeaveRequest.class);
            q.setParameter("st", status);
            q.setParameter("p", like);
            return q.list();
        }
    }

    public long countByUserAndStatusHql(Long userId, LeaveStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> q = session.createQuery(
                    "SELECT COUNT(lr.id) FROM LeaveRequest lr WHERE lr.user.id = :uid AND lr.status = :st",
                    Long.class);
            q.setParameter("uid", userId);
            q.setParameter("st", status);
            return q.uniqueResult();
        }
    }

    public long countPendingHql() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> q = session.createQuery(
                    "SELECT COUNT(lr.id) FROM LeaveRequest lr WHERE lr.status = :st",
                    Long.class);
            q.setParameter("st", LeaveStatus.PENDING);
            return q.uniqueResult();
        }
    }

    public long countAllHql() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> q = session.createQuery("SELECT COUNT(lr.id) FROM LeaveRequest lr", Long.class);
            return q.uniqueResult();
        }
    }

    public long countByStatusHql(LeaveStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> q = session.createQuery(
                    "SELECT COUNT(lr.id) FROM LeaveRequest lr WHERE lr.status = :st",
                    Long.class);
            q.setParameter("st", status);
            return q.uniqueResult();
        }
    }
}
