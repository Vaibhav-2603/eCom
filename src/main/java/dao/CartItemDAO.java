package dao;

import common.JPAUtil;
import entity.CartItem;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import java.util.List;

public class CartItemDAO {

    public void save(CartItem item) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(item);
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    public CartItem findByCartIdAndProductId(Long cartId, Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<CartItem> query = em.createQuery(
                    "SELECT ci FROM CartItem ci WHERE ci.cartId = :cid AND ci.productId = :pid",
                    CartItem.class
            );
            query.setParameter("cid", cartId);
            query.setParameter("pid", productId);

            return query.getResultStream().findFirst().orElse(null);

        } finally {
            em.close();
        }
    }

    public List<CartItem> findByCartId(Long cartId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<CartItem> query = em.createQuery(
                    "SELECT ci FROM CartItem ci WHERE ci.cartId = :cid",
                    CartItem.class
            );
            query.setParameter("cid", cartId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public CartItem findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(CartItem.class, id);
        } finally {
            em.close();
        }
    }

    public void update(CartItem item) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(item);
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    public void delete(Long itemId) {

        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();

            CartItem item = em.find(CartItem.class, itemId);

            if (item != null) {
                em.remove(item);
            }

            em.getTransaction().commit();

        } finally {
            em.close();
        }
    }

    public void deleteByCartId(Long cartId) {

        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();

            em.createQuery("DELETE FROM CartItem c WHERE c.cartId = :cartId")
                    .setParameter("cartId", cartId)
                    .executeUpdate();

            em.getTransaction().commit();

        } finally {
            em.close();
        }
    }
}