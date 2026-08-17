package sn.isi.microbank.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import sn.isi.microbank.model.Client;

import java.util.List;

public class ClientDAO {

    public Client save(Client client) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(client);
            em.getTransaction().commit();
            return client;
        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public Client update(Client client) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Client merged = em.merge(client);
            em.getTransaction().commit();
            return merged;
        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public void delete(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Client client = em.find(Client.class, id);
            if (client != null) {
                em.remove(client);
            }
            em.getTransaction().commit();
        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public Client findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Client.class, id);
        } finally {
            em.close();
        }
    }

    public List<Client> search(String search, int page, int size) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String jpql = "SELECT c FROM Client c WHERE (:search IS NULL OR :search = '' " +
                    "OR LOWER(c.nom) LIKE LOWER(CONCAT('%', :search, '%')) " +
                    "OR LOWER(c.prenom) LIKE LOWER(CONCAT('%', :search, '%')) " +
                    "OR c.telephone LIKE CONCAT('%', :search, '%') " +
                    "OR c.numeroPiece LIKE CONCAT('%', :search, '%')) " +
                    "ORDER BY c.id";
            TypedQuery<Client> query = em.createQuery(jpql, Client.class);
            query.setParameter("search", search);
            query.setFirstResult(page * size);
            query.setMaxResults(size);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countSearch(String search) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String jpql = "SELECT COUNT(c) FROM Client c WHERE (:search IS NULL OR :search = '' " +
                    "OR LOWER(c.nom) LIKE LOWER(CONCAT('%', :search, '%')) " +
                    "OR LOWER(c.prenom) LIKE LOWER(CONCAT('%', :search, '%')) " +
                    "OR c.telephone LIKE CONCAT('%', :search, '%') " +
                    "OR c.numeroPiece LIKE CONCAT('%', :search, '%'))";
            TypedQuery<Long> query = em.createQuery(jpql, Long.class);
            query.setParameter("search", search);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    public long countAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Long> query = em.createQuery("SELECT COUNT(c) FROM Client c", Long.class);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }
}