package armedixRetirerSesMedicamentsSequences {
    private import armedixParts::*;

    occurrence retirerSesMedicamentsS1 {
        part scannerOrdonnance: ScannerOrdonnance;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part ihm: IHM;

        message ordonnance of Prescription from scannerOrdonnance to logicielArmediX;
        message verifierDroitEtStock of Prescription from logicielArmediX to baseDonnees;
        message stockIndisponible of Disponibilite from baseDonnees to logicielArmediX;
        message afficherRupture of MessageIHM from logicielArmediX to ihm;
    }

    /* refus du pharmacien : le détail de l'échange avec le poste est dans validerDelivranceS1 */
    occurrence retirerSesMedicamentsS2 {
        part scannerOrdonnance: ScannerOrdonnance;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part postePharmacien: PostePharmacien;
        part ihm: IHM;

        message ordonnance of Prescription from scannerOrdonnance to logicielArmediX;
        message verifierDroitEtStock of Prescription from logicielArmediX to baseDonnees;
        message stockDisponible of Disponibilite from baseDonnees to logicielArmediX;
        message demanderValidation of Prescription from logicielArmediX to postePharmacien;
        message refus of Decision from postePharmacien to logicielArmediX;
        message afficherVersComptoir of MessageIHM from logicielArmediX to ihm;
    }

    occurrence retirerSesMedicamentsS3 {
        part scannerOrdonnance: ScannerOrdonnance;
        part terminalPaiement: TerminalPaiement;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part postePharmacien: PostePharmacien;
        part ihm: IHM;
        part compartiment: Compartiment;

        message ordonnance of Prescription from scannerOrdonnance to logicielArmediX;
        message verifierDroitEtStock of Prescription from logicielArmediX to baseDonnees;
        message stockDisponible of Disponibilite from baseDonnees to logicielArmediX;
        message demanderValidation of Prescription from logicielArmediX to postePharmacien;
        message validation of Decision from postePharmacien to logicielArmediX;
        message afficherPayer of MessageIHM from logicielArmediX to ihm;
        message verifierPaiement of Paiement from terminalPaiement to logicielArmediX;
        message afficherPaiementRefuse of MessageIHM from logicielArmediX to ihm;
        message afficherPayer2 of MessageIHM from logicielArmediX to ihm;
        message verifierPaiement2 of Paiement from terminalPaiement to logicielArmediX;
        message ouvrir from logicielArmediX to compartiment;
        message compartimentFerme from compartiment to logicielArmediX;
        message mettreAJour of Prescription from logicielArmediX to baseDonnees;
    }

    occurrence retirerSesMedicamentsS4 {
        part scannerOrdonnance: ScannerOrdonnance;
        part terminalPaiement: TerminalPaiement;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part postePharmacien: PostePharmacien;
        part ihm: IHM;
        part compartiment: Compartiment;

        message ordonnance of Prescription from scannerOrdonnance to logicielArmediX;
        message verifierDroitEtStock of Prescription from logicielArmediX to baseDonnees;
        message stockDisponible of Disponibilite from baseDonnees to logicielArmediX;
        message demanderValidation of Prescription from logicielArmediX to postePharmacien;
        message validation of Decision from postePharmacien to logicielArmediX;
        message afficherPayer of MessageIHM from logicielArmediX to ihm;
        message verifierPaiement of Paiement from terminalPaiement to logicielArmediX;
        message ouvrir from logicielArmediX to compartiment;
        message compartimentFerme from compartiment to logicielArmediX;
        message mettreAJour of Prescription from logicielArmediX to baseDonnees;
    }
}
