package armedixRetirerSesMedicaments {
    private import armedixParts::*;
    private import ScalarValues::Boolean;

    action def RetirerSesMedicaments {
        attribute patientIdentifie : Boolean;
        attribute stockDisponible : Boolean;
        attribute delivranceValidee : Boolean;
        attribute paiementAccepte : Boolean;

        action lireOrdonnance;
        action verifierDroitEtStock;
        action afficherRupture;
        action demanderValidationPharmacien;
        action afficherVersComptoir;
        action demanderPaiement;
        action afficherPaiementRefuse;
        action ouvrirCompartiment;
        action mettreAJourStock;

        decide decide0;
        decide decide1;
        decide decide2;
        merge merge0;

        first start;
        succession start if patientIdentifie then lireOrdonnance;
        succession lireOrdonnance then verifierDroitEtStock;
        succession verifierDroitEtStock then decide0;
        succession decide0 if not stockDisponible then afficherRupture;
        succession decide0 if stockDisponible then demanderValidationPharmacien;
        succession demanderValidationPharmacien then decide1;
        succession decide1 if not delivranceValidee then afficherVersComptoir;
        succession decide1 if delivranceValidee then merge0;
        succession merge0 then demanderPaiement;
        succession demanderPaiement then decide2;
        succession decide2 if not paiementAccepte then afficherPaiementRefuse;
        succession decide2 if paiementAccepte then ouvrirCompartiment;
        succession afficherPaiementRefuse then merge0;
        succession ouvrirCompartiment then mettreAJourStock;
        succession mettreAJourStock then done;
        succession afficherRupture then done;
        succession afficherVersComptoir then done;
    }

    action retirerSesMedicaments: RetirerSesMedicaments;
}
