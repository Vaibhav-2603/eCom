package dao;

import common.JPAUtil;
import entity.User;
import enums.Role;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import java.util.List;

public class AdminDAO {

    // Get all users (non-admin)
    public List<User> findAllUsers() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<User> query = em.createQuery(
                    "SELECT u FROM User u WHERE u.role != :role",
                    User.class
            );
            query.setParameter("role", Role.ADMIN);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    // Get all vendors
    public List<User> findAllVendors() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<User> query = em.createQuery(
                    "SELECT u FROM User u WHERE u.role = :role",
                    User.class
            );
            query.setParameter("role", Role.VENDOR);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    // Approve vendor
    public void approveVendor(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            User vendor = em.find(User.class, id);
            if (vendor != null && vendor.getRole() == Role.VENDOR) {
                vendor.setActive(true);
            }
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    // Block vendor
    public void blockVendor(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            User vendor = em.find(User.class, id);
            if (vendor != null && vendor.getRole() == Role.VENDOR) {
                vendor.setActive(false);
            }
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    /**
     * Delete vendor and all related data.
     *
     * Deletion order (to respect FK constraints):
     *   1. CartItems  referencing this vendor's products  (cart_items.productId → products.id)
     *   2. Products   belonging to this vendor            (products.vendor_id  → users.id)
     *   3. Vendor     user row
     *
     * After each JPQL bulk-delete we call em.flush() so Hibernate syncs its
     * first-level cache with the database before the next statement runs.
     */
    public void deleteVendor(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            User vendor = em.find(User.class, id);
            if (vendor != null && vendor.getRole() == Role.VENDOR) {

                // Step 1: Remove cart items that reference this vendor's products
                em.createQuery(
                    "DELETE FROM CartItem ci WHERE ci.productId IN " +
                    "(SELECT p.id FROM Product p WHERE p.vendor.id = :vid)"
                ).setParameter("vid", id).executeUpdate();

                // Flush so DB sees cart_items deletion before products deletion
                em.flush();

                // Step 2: Remove all products belonging to this vendor
                em.createQuery(
                    "DELETE FROM Product p WHERE p.vendor.id = :vid"
                ).setParameter("vid", id).executeUpdate();

                // Flush so DB sees products deletion before user deletion
                em.flush();

                // Step 3: Evict any stale vendor reference from 1st-level cache
                //         and re-fetch a clean managed instance before removal
                em.clear();
                User managedVendor = em.find(User.class, id);
                if (managedVendor != null) {
                    em.remove(managedVendor);
                }
            }

            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    // Toggle user active status (block / unblock)
    public void toggleUserStatus(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            User user = em.find(User.class, id);
            if (user != null) {
                user.setActive(!user.isActive());
            }
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    // Delete user
    public void deleteUser(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            User user = em.find(User.class, id);
            if (user != null) {
                em.remove(user);
            }
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }
}
