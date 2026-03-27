package dao;

import entities.Evenement;
import jakarta.ejb.Local;
import java.util.List;

@Local
public interface EvenementDao {
    void enregistrer(Evenement evenement);
    Evenement trouverParId(Long id);
    List<Evenement> trouverParOrganisateur(Long organisateurId);
    List<Evenement> trouverTous();
    Evenement mettreAJour(Evenement evenement);
    void supprimer(Long id);
}
