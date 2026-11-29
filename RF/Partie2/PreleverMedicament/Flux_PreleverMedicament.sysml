package armedixPreleverMedicament {
    private import armedixParts::*;
    private import ScalarValues::Boolean;

    action def PreleverMedicament {
        attribute soignantIdentifie : Boolean;
        attribute prescriptionValide : Boolean;
        attribute disponible : Boolean;

        action recupererPrescription;
        action verifierPrescription;
        action afficherPrelevementRefuse;
        action enregistrerTentative;
        action verifierDisponibilite;
        action enregistrerPrelevement;
        action ouvrirCompartiment;
        action mettreAJourStock;
        action verrouillerCompartiment;
        action afficherIndisponible;
        action demanderUrgencePUI;

        decide decide0;
        decide decide1;

        first start;
        succession start if soignantIdentifie then recupererPrescription;
        succession recupererPrescription then verifierPrescription;
        succession verifierPrescription then decide0;
        succession decide0 if not prescriptionValide then afficherPrelevementRefuse;
        succession decide0 if prescriptionValide then verifierDisponibilite;
        succession afficherPrelevementRefuse then enregistrerTentative;
        succession enregistrerTentative then done;
        succession verifierDisponibilite then decide1;
        succession decide1 if disponible then enregistrerPrelevement;
        succession decide1 if not disponible then afficherIndisponible;
        succession enregistrerPrelevement then ouvrirCompartiment;
        succession ouvrirCompartiment then mettreAJourStock;
        succession mettreAJourStock then verrouillerCompartiment;
        succession verrouillerCompartiment then done;
        succession afficherIndisponible then demanderUrgencePUI;
        succession demanderUrgencePUI then done;
    }

    action preleverMedicament: PreleverMedicament;
}
