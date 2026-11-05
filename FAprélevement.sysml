package PrelevementSoignant {

    part def ArmediXCare;
    part def Soignant;

    // ---------- Vue des cas d'utilisation ----------
    use case def SIdentifier {
        subject armoire : ArmediXCare;
        actor soignant : Soignant;
    }

    use case def PreleverMedicament {
        subject armoire : ArmediXCare;
        actor soignant : Soignant;
        include use case sIdentifier : SIdentifier;
    }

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
        succession verrouillerCompartiment then fin;

        succession afficherIndisponible then demanderUrgencePUI;
        succession demanderUrgencePUI then fin;
        succession verrouillerCompartiment then fin;

        
        then done;
        succession verrouillerCompartiment then done;
    }

    // ---------- Vue des séquences ----------
    part sequencePrelevement {
        part soignant : Soignant;
        part ecran;
        part logiciel;
        part stock;
        part compartiment;

        message saisirPrescription from soignant to ecran;
        message transmettrePrescription from ecran to logiciel;
        message verifierDisponibilite from logiciel to stock;
        message reponseDisponible from stock to logiciel;
        message enregistrerPrelevement from logiciel to logiciel;
        message ouvrir from logiciel to compartiment;
        message boiteRetiree from compartiment to logiciel;
        message mettreAJourStock from logiciel to stock;
        message verrouiller from logiciel to compartiment;
        message afficherConfirmation from logiciel to ecran;
    }
}