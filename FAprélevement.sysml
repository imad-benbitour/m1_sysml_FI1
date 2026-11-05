package PrelevementSoignant {
    private import ScalarValues::Boolean;
    


    part def ArmediXCare;
    part def Soignant;

    // ---------- Vue des cas d'utilisation ----------


    // ---------- Vue des flux d'action ----------
    action def PreleverMedicamentFlux {
        attribute disponible : Boolean;

        action lirePrescription;
        action verifierDisponibilite;
        action enregistrerPrelevement;
        action ouvrirCompartiment;
        
        action mettreAJourStock;
        action verrouillerCompartiment;
        action afficherIndisponible;
        action demanderUrgencePUI;

        first start;
        then lirePrescription;
        then verifierDisponibilite;
        then decide decision;
            if disponible then enregistrerPrelevement;
            if not disponible then afficherIndisponible;

        succession enregistrerPrelevement then ouvrirCompartiment;
        succession ouvrirCompartiment then mettreAJourStock ;
        succession mettreAJourStock then verrouillerCompartiment;
        succession verrouillerCompartiment then done;

        succession afficherIndisponible then demanderUrgencePUI;
        succession demanderUrgencePUI then done;

        
        
    }

    // ---------- Vue des séquences ----------
}