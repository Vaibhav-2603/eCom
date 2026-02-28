package dao;

import common.JPAUtil;
import entity.Cart;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

public class CartDAO {

    public Cart findByUserId(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Cart> query = em.createQuery(
                    "SELECT c FROM Cart c WHERE c.userId = :uid",
                    Cart.class
            );
            query.setParameter("uid", userId);

            return query.getResultStream().findFirst().orElse(null);

        } finally {
            em.close();
        }
    }

    public void save(Cart cart) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(cart);
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }
}