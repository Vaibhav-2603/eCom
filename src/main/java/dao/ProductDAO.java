package dao;

import common.JPAUtil;
import entity.Product;
import entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import java.util.List;

public class ProductDAO {

    public void save(Product product) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(product);
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    public List<Product> findAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT p FROM Product p",
                    Product.class
            ).getResultList();
        } finally {
            em.close();
        }
    }

    public Product findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            // Use JOIN FETCH to eagerly load the vendor within the same session,
            // preventing LazyInitializationException after the EntityManager closes.
            List<Product> results = em.createQuery(
                    "SELECT p FROM Product p LEFT JOIN FETCH p.vendor WHERE p.id = :id",
                    Product.class
            ).setParameter("id", id).getResultList();
            return results.isEmpty() ? null : results.get(0);
        } finally {
            em.close();
        }
    }

    // 🔥 FIXED METHOD (COMPARE BY ID)
    public List<Product> findByVendor(User vendor) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Product> query =
                    em.createQuery(
                            "SELECT p FROM Product p WHERE p.vendor.id = :vendorId",
                            Product.class
                    );
            query.setParameter("vendorId", vendor.getId());
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public void update(Product product) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(product);
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    public void deleteByVendorId(Long vendorId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery("DELETE FROM Product p WHERE p.vendor.id = :vendorId")
              .setParameter("vendorId", vendorId)
              .executeUpdate();
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    public void delete(Product product) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Product managed = em.merge(product);
            em.remove(managed);
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    public List<Product> findByCategory(String category) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT p FROM Product p WHERE LOWER(p.category) = LOWER(:category)",
                            Product.class)
                    .setParameter("category", category)
                    .getResultList();
        } finally {
            em.close();
        }
    }

}