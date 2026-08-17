package sn.isi.microbank.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import sn.isi.microbank.model.Account;
import sn.isi.microbank.model.Client;
import sn.isi.microbank.model.Operation;
import sn.isi.microbank.model.User;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public class AccountDAO {

    public Account save(Account account) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(account);
            em.getTransaction().commit();
            return account;
        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public Account update(Account account) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Account merged = em.merge(account);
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

    public Account findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Account> query = em.createQuery(
                    "SELECT a FROM Account a JOIN FETCH a.client WHERE a.id = :id", Account.class);
            query.setParameter("id", id);
            List<Account> results = query.getResultList();
            return results.isEmpty() ? null : results.get(0);
        } finally {
            em.close();
        }
    }

    public Account findByNumeroCompte(String numeroCompte) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Account> query = em.createQuery(
                    "SELECT a FROM Account a JOIN FETCH a.client WHERE a.numeroCompte = :numero", Account.class);
            query.setParameter("numero", numeroCompte);
            List<Account> results = query.getResultList();
            return results.isEmpty() ? null : results.get(0);
        } finally {
            em.close();
        }
    }

    public List<Account> findByClientId(Long clientId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Account> query = em.createQuery(
                    "SELECT a FROM Account a JOIN FETCH a.client WHERE a.client.id = :clientId ORDER BY a.id", Account.class);
            query.setParameter("clientId", clientId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Account> findAll(int page, int size) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Account> query = em.createQuery(
                    "SELECT a FROM Account a JOIN FETCH a.client ORDER BY a.id DESC", Account.class);
            query.setFirstResult(page * size);
            query.setMaxResults(size);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Long> query = em.createQuery("SELECT COUNT(a) FROM Account a", Long.class);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    public BigDecimal sumAllSoldes() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<BigDecimal> query = em.createQuery(
                    "SELECT COALESCE(SUM(a.solde), 0) FROM Account a", BigDecimal.class);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    public boolean existsByNumeroCompte(String numeroCompte) {
        return findByNumeroCompte(numeroCompte) != null;
    }

    public Account open(Long clientId, Account.Type type, BigDecimal depotInitial, Long userId) {

        EntityManager em = JPAUtil.getEntityManager();
        try {
            Client client = em.find(Client.class, clientId);
            if (client == null) {
                throw new IllegalArgumentException("Client introuvable.");
            }
            if (depotInitial != null && depotInitial.compareTo(BigDecimal.ZERO) < 0) {
                throw new IllegalArgumentException("Le depot initial ne peut pas etre negatif.");
            }

            em.getTransaction().begin();

            Account account = new Account();
            account.setClient(client);
            account.setType(type);
            account.setNumeroCompte(generateNumeroCompte());
            account.setSolde(depotInitial != null ? depotInitial : BigDecimal.ZERO);
            em.persist(account);

            if (depotInitial != null && depotInitial.compareTo(BigDecimal.ZERO) > 0) {
                Operation operation = new Operation();
                operation.setReference("OP-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
                operation.setType(Operation.Type.DEPOT);
                operation.setMontant(depotInitial);
                operation.setDescription("Depot initial a l'ouverture du compte");
                operation.setCompte(account);
                operation.setUser(em.getReference(User.class, userId));
                em.persist(operation);
            }

            em.getTransaction().commit();
            return account;

        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    private String generateNumeroCompte() {
        return "CPT-" + (100000 + (int) (Math.random() * 900000));
    }
}