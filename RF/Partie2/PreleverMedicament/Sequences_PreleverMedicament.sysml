package armedixPreleverMedicamentSequences {
    private import armedixParts::*;

    occurrence preleverMedicamentS1 {
        part ihm: IHM;
        part logicielArmediX: LogicielArmediX;
        part logicielPUI: LogicielPUI;
        part baseDonnees: BaseDonnees;
        part compartiment: Compartiment;

        message demandePrelevement of Patient from ihm to logicielArmediX;
        message recupererPrescription of Patient from logicielArmediX to logicielPUI;
        message prescription of Prescription from logicielPUI to logicielArmediX;
        message verifierDisponibilite of Prescription from logicielArmediX to baseDonnees;
        message reponseDisponible of Disponibilite from baseDonnees to logicielArmediX;
        message enregistrerPrelevement of MouvementStock from logicielArmediX to baseDonnees;
        message ouvrir from logicielArmediX to compartiment;
        message boiteRetiree from compartiment to logicielArmediX;
        message mettreAJourStock of MouvementStock from logicielArmediX to baseDonnees;
        message verrouiller from logicielArmediX to compartiment;
        message afficherConfirmation of MessageIHM from logicielArmediX to ihm;
    }

    occurrence preleverMedicamentS2 {
        part ihm: IHM;
        part logicielArmediX: LogicielArmediX;
        part logicielPUI: LogicielPUI;
        part baseDonnees: BaseDonnees;

        message demandePrelevement of Patient from ihm to logicielArmediX;
        message recupererPrescription of Patient from logicielArmediX to logicielPUI;
        message prescription of Prescription from logicielPUI to logicielArmediX;
        message verifierDisponibilite of Prescription from logicielArmediX to baseDonnees;
        message reponseIndisponible of Disponibilite from baseDonnees to logicielArmediX;
        message afficherIndisponible of MessageIHM from logicielArmediX to ihm;
        message demandeUrgente of Prescription from logicielArmediX to logicielPUI;
    }

    occurrence preleverMedicamentS3 {
        part ihm: IHM;
        part logicielArmediX: LogicielArmediX;
        part logicielPUI: LogicielPUI;
        part baseDonnees: BaseDonnees;

        message demandePrelevement of Patient from ihm to logicielArmediX;
        message recupererPrescription of Patient from logicielArmediX to logicielPUI;
        message prescription of Prescription from logicielPUI to logicielArmediX;
        message afficherPrelevementRefuse of MessageIHM from logicielArmediX to ihm;
        message enregistrerTentative of Prescription from logicielArmediX to baseDonnees;
    }
}
