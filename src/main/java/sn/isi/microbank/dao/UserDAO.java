package sn.isi.microbank.dao;

import jakarta.persistence.EntityManager;
import sn.isi.microbank.model.User;

public class UserDAO {

    public User seConnecter(String login, String motDePasse) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            return em.createQuery(
                    "SELECT u FROM User u WHERE u.login = :login AND u.motDePasse = :motDePasse",
                    User.class
                )
                .setParameter("login", login)
                .setParameter("motDePasse", motDePasse)
                .getResultStream()
                .findFirst()
                .orElse(null);
        } finally {
            em.close();
        }
    }
}
