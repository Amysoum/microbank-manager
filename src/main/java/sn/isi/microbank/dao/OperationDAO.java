package sn.isi.microbank.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;
import jakarta.persistence.TypedQuery;
import sn.isi.microbank.model.Account;
import sn.isi.microbank.model.Operation;
import sn.isi.microbank.model.User;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

public class OperationDAO {

    public Operation deposit(Long compteId, BigDecimal montant, String description, Long userId) {

        if (montant == null || montant.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Le montant doit etre superieur a zero.");
        }

        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            Account compte = em.find(Account.class, compteId, LockModeType.PESSIMISTIC_WRITE);

            if (compte == null) {
                throw new IllegalArgumentException("Compte introuvable.");
            }
            if (compte.getStatut() != Account.Statut.ACTIF) {
                throw new IllegalStateException("Le compte n'est pas actif.");
            }

            compte.setSolde(compte.getSolde().add(montant));

            Operation operation = new Operation();
            operation.setReference(generateReference());
            operation.setType(Operation.Type.DEPOT);
            operation.setMontant(montant);
            operation.setDescription(description != null && !description.isEmpty() ? description : "Depot");
            operation.setCompte(compte);
            operation.setUser(em.getReference(User.class, userId));

            em.persist(operation);

            em.getTransaction().commit();
            return operation;

        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public Operation withdraw(Long compteId, BigDecimal montant, String description, Long userId) {

        if (montant == null || montant.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Le montant doit etre superieur a zero.");
        }

        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            Account compte = em.find(Account.class, compteId, LockModeType.PESSIMISTIC_WRITE);

            if (compte == null) {
                throw new IllegalArgumentException("Compte introuvable.");
            }
            if (compte.getStatut() != Account.Statut.ACTIF) {
                throw new IllegalStateException("Le compte n'est pas actif.");
            }
            if (compte.getSolde().compareTo(montant) < 0) {
                throw new IllegalStateException("Solde insuffisant pour effectuer ce retrait.");
            }

            compte.setSolde(compte.getSolde().subtract(montant));

            Operation operation = new Operation();
            operation.setReference(generateReference());
            operation.setType(Operation.Type.RETRAIT);
            operation.setMontant(montant);
            operation.setDescription(description != null && !description.isEmpty() ? description : "Retrait");
            operation.setCompte(compte);
            operation.setUser(em.getReference(User.class, userId));

            em.persist(operation);

            em.getTransaction().commit();
            return operation;

        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public void transfer(Long compteSourceId, Long compteDestId, BigDecimal montant,
                          String description, Long userId) {

        if (montant == null || montant.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Le montant doit etre superieur a zero.");
        }
        if (compteSourceId.equals(compteDestId)) {
            throw new IllegalArgumentException("Les comptes source et destination doivent etre differents.");
        }

        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            Account source = em.find(Account.class, compteSourceId, LockModeType.PESSIMISTIC_WRITE);
            Account destination = em.find(Account.class, compteDestId, LockModeType.PESSIMISTIC_WRITE);

            if (source == null) {
                throw new IllegalArgumentException("Compte source introuvable.");
            }
            if (destination == null) {
                throw new IllegalArgumentException("Compte destination introuvable.");
            }
            if (source.getStatut() != Account.Statut.ACTIF) {
                throw new IllegalStateException("Le compte source n'est pas actif.");
            }
            if (destination.getStatut() != Account.Statut.ACTIF) {
                throw new IllegalStateException("Le compte destination n'est pas actif.");
            }
            if (source.getSolde().compareTo(montant) < 0) {
                throw new IllegalStateException("Solde insuffisant sur le compte source.");
            }

            source.setSolde(source.getSolde().subtract(montant));
            Operation opDebit = new Operation();
            opDebit.setReference(generateReference());
            opDebit.setType(Operation.Type.VIREMENT_EMIS);
            opDebit.setMontant(montant);
            opDebit.setDescription("Virement vers " + destination.getNumeroCompte()
                    + (description != null && !description.isEmpty() ? " - " + description : ""));
            opDebit.setCompte(source);
            opDebit.setUser(em.getReference(User.class, userId));
            em.persist(opDebit);

            destination.setSolde(destination.getSolde().add(montant));
            Operation opCredit = new Operation();
            opCredit.setReference(generateReference());
            opCredit.setType(Operation.Type.VIREMENT_RECU);
            opCredit.setMontant(montant);
            opCredit.setDescription("Virement depuis " + source.getNumeroCompte()
                    + (description != null && !description.isEmpty() ? " - " + description : ""));
            opCredit.setCompte(destination);
            opCredit.setUser(em.getReference(User.class, userId));
            em.persist(opCredit);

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

    public List<Operation> findByCompteId(Long compteId, int page, int size) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Operation> query = em.createQuery(
                    "SELECT o FROM Operation o WHERE o.compte.id = :compteId ORDER BY o.dateOperation DESC",
                    Operation.class);
            query.setParameter("compteId", compteId);
            query.setFirstResult(page * size);
            query.setMaxResults(size);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countByCompteId(Long compteId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Long> query = em.createQuery(
                    "SELECT COUNT(o) FROM Operation o WHERE o.compte.id = :compteId", Long.class);
            query.setParameter("compteId", compteId);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    public List<Operation> findByCompteFiltered(Long compteId, Operation.Type type,
            LocalDateTime dateDebut, LocalDateTime dateFin,
            BigDecimal montantMin, BigDecimal montantMax, int page, int size) {

        EntityManager em = JPAUtil.getEntityManager();
        try {
            StringBuilder jpql = new StringBuilder("SELECT o FROM Operation o WHERE o.compte.id = :compteId ");

            if (type != null) {
                jpql.append("AND o.type = :type ");
            }
            if (dateDebut != null) {
                jpql.append("AND o.dateOperation >= :dateDebut ");
            }
            if (dateFin != null) {
                jpql.append("AND o.dateOperation <= :dateFin ");
            }
            if (montantMin != null) {
                jpql.append("AND o.montant >= :montantMin ");
            }
            if (montantMax != null) {
                jpql.append("AND o.montant <= :montantMax ");
            }
            jpql.append("ORDER BY o.dateOperation DESC");

            TypedQuery<Operation> query = em.createQuery(jpql.toString(), Operation.class);
            query.setParameter("compteId", compteId);

            if (type != null) {
                query.setParameter("type", type);
            }
            if (dateDebut != null) {
                query.setParameter("dateDebut", dateDebut);
            }
            if (dateFin != null) {
                query.setParameter("dateFin", dateFin);
            }
            if (montantMin != null) {
                query.setParameter("montantMin", montantMin);
            }
            if (montantMax != null) {
                query.setParameter("montantMax", montantMax);
            }

            query.setFirstResult(page * size);
            query.setMaxResults(size);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countByCompteFiltered(Long compteId, Operation.Type type,
            LocalDateTime dateDebut, LocalDateTime dateFin,
            BigDecimal montantMin, BigDecimal montantMax) {

        EntityManager em = JPAUtil.getEntityManager();
        try {
            StringBuilder jpql = new StringBuilder("SELECT COUNT(o) FROM Operation o WHERE o.compte.id = :compteId ");

            if (type != null) {
                jpql.append("AND o.type = :type ");
            }
            if (dateDebut != null) {
                jpql.append("AND o.dateOperation >= :dateDebut ");
            }
            if (dateFin != null) {
                jpql.append("AND o.dateOperation <= :dateFin ");
            }
            if (montantMin != null) {
                jpql.append("AND o.montant >= :montantMin ");
            }
            if (montantMax != null) {
                jpql.append("AND o.montant <= :montantMax ");
            }

            TypedQuery<Long> query = em.createQuery(jpql.toString(), Long.class);
            query.setParameter("compteId", compteId);

            if (type != null) {
                query.setParameter("type", type);
            }
            if (dateDebut != null) {
                query.setParameter("dateDebut", dateDebut);
            }
            if (dateFin != null) {
                query.setParameter("dateFin", dateFin);
            }
            if (montantMin != null) {
                query.setParameter("montantMin", montantMin);
            }
            if (montantMax != null) {
                query.setParameter("montantMax", montantMax);
            }

            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    public List<Operation> findForStatement(Long compteId, LocalDateTime dateDebut, LocalDateTime dateFin) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            StringBuilder jpql = new StringBuilder("SELECT o FROM Operation o WHERE o.compte.id = :compteId ");

            if (dateDebut != null) {
                jpql.append("AND o.dateOperation >= :dateDebut ");
            }
            if (dateFin != null) {
                jpql.append("AND o.dateOperation <= :dateFin ");
            }
            jpql.append("ORDER BY o.dateOperation ASC");

            TypedQuery<Operation> query = em.createQuery(jpql.toString(), Operation.class);
            query.setParameter("compteId", compteId);

            if (dateDebut != null) {
                query.setParameter("dateDebut", dateDebut);
            }
            if (dateFin != null) {
                query.setParameter("dateFin", dateFin);
            }

            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countToday() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            LocalDateTime debut = LocalDateTime.now().toLocalDate().atStartOfDay();
            LocalDateTime fin = debut.plusDays(1);

            TypedQuery<Long> query = em.createQuery(
                    "SELECT COUNT(o) FROM Operation o WHERE o.dateOperation >= :debut AND o.dateOperation < :fin",
                    Long.class);
            query.setParameter("debut", debut);
            query.setParameter("fin", fin);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    private String generateReference() {
        return "OP-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
}