package dao;

import entities.Evenement;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.util.List;

@Stateless
public class EvenementDaoImpl implements EvenementDao {

    @PersistenceContext(unitName = "EventPU")
    private EntityManager em;

    @Override
    public void enregistrer(Evenement evenement) {
        em.persist(evenement);
        em.flush();
    }

    @Override
    public Evenement trouverParId(Long id) {
        return em.find(Evenement.class, id);
    }

    @Override
    public List<Evenement> trouverParOrganisateur(Long organisateurId) {
        TypedQuery<Evenement> query = em.createQuery("SELECT e FROM Evenement e WHERE e.organisateur.id = :orgId", Evenement.class);
        query.setParameter("orgId", organisateurId);
        return query.getResultList();
    }

    @Override
    public List<Evenement> trouverTous() {
        TypedQuery<Evenement> query = em.createQuery("SELECT e FROM Evenement e", Evenement.class);
        return query.getResultList();
    }

    @Override
    public Evenement mettreAJour(Evenement evenement) {
        return em.merge(evenement);
    }

    @Override
    public void supprimer(Long id) {
        Evenement e = trouverParId(id);
        if (e != null) {
            em.remove(e);
        }
    }
}
