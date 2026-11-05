package armedix {
    package parts {
        /* lignes de vie */
        part def Patient;
        part def IHM;
        part def ScannerOrdonnance;
        part def LogicielArmediX;
        part def BaseDonnees;
        part def TerminalPaiement;
        part def Compartiment;

        /* payloads des messages */
        part def Ordonnance;
        part def Prescription;
        part def Disponibilite;
        part def MessageIHM;
        part def CarteBancaire;
        part def Paiement;
        part def Medicament;
    }

    private import armedix::parts::*;

    package sequences {
        /* S1 : rupture de stock */
        occurrence retirerSesMedicamentsS1 {
            part patient: Patient;
            part ihm: IHM;
            part scannerOrdonnance: ScannerOrdonnance;
            part logicielArmediX: LogicielArmediX;
            part baseDonnees: BaseDonnees;

            message presenterOrdonnance of Ordonnance from patient to scannerOrdonnance;
            message ordonnance of Prescription from scannerOrdonnance to logicielArmediX;
            message verifierDroitEtStock of Prescription from logicielArmediX to baseDonnees;
            message stockIndisponible of Disponibilite from baseDonnees to logicielArmediX;
            message afficherRupture of MessageIHM from logicielArmediX to ihm;
            message ruptureStock from ihm to patient;
        }

                /* S2 : paiement refusé une ou plusieurs fois (boucle) puis accepté */
                occurrence retirerSesMedicamentsS2 {
            part patient: Patient;
            part ihm: IHM;
            part scannerOrdonnance: ScannerOrdonnance;
            part logicielArmediX: LogicielArmediX;
            part baseDonnees: BaseDonnees;
            part terminalPaiement: TerminalPaiement;
            part compartiment: Compartiment;

            message presenterOrdonnance of Ordonnance
                from patient to scannerOrdonnance;

            message ordonnance of Prescription
                from scannerOrdonnance to logicielArmediX;

            message verifierDroitEtStock of Prescription
                from logicielArmediX to baseDonnees;

            message stockDisponible of Disponibilite
                from baseDonnees to logicielArmediX;

            loop action tentativePaiement {
                // Résultat à fournir pour chaque tentative de paiement.
                out attribute paiementAccepte: Boolean;

                message afficherPayer of MessageIHM
                    from logicielArmediX to ihm;

                message payer
                    from ihm to patient;

                message presenterCarteBancaire of CarteBancaire
                    from patient to terminalPaiement;

                message verifierPaiement of Paiement
                    from terminalPaiement to logicielArmediX;

                if not paiementAccepte {
                    message afficherPaiementRefuse of MessageIHM
                        from logicielArmediX to ihm;

                    message paiementRefuse
                        from ihm to patient;
                }
            } until tentativePaiement.paiementAccepte;

            message ouvrir
                from logicielArmediX to compartiment;

            message distribuer of Medicament
                from compartiment to patient;

            message compartimentFerme
                from compartiment to logicielArmediX;

            message mettreAJour of Prescription
                from logicielArmediX to baseDonnees;
        }

        /* S3 : paiement accepté, distribution */
        occurrence retirerSesMedicamentsS3 {
            part patient: Patient;
            part ihm: IHM;
            part scannerOrdonnance: ScannerOrdonnance;
            part logicielArmediX: LogicielArmediX;
            part baseDonnees: BaseDonnees;
            part terminalPaiement: TerminalPaiement;
            part compartiment: Compartiment;

            message presenterOrdonnance of Ordonnance from patient to scannerOrdonnance;
            message ordonnance of Prescription from scannerOrdonnance to logicielArmediX;
            message verifierDroitEtStock of Prescription from logicielArmediX to baseDonnees;
            message stockDisponible of Disponibilite from baseDonnees to logicielArmediX;
            message afficherPayer of MessageIHM from logicielArmediX to ihm;
            message payer from ihm to patient;
            message presenterCarteBancaire of CarteBancaire from patient to terminalPaiement;
            message verifierPaiement of Paiement from terminalPaiement to logicielArmediX;
            message ouvrir from logicielArmediX to compartiment;
            message distribuer of Medicament from compartiment to patient;
            message compartimentFerme from compartiment to logicielArmediX;
            message mettreAJour of Prescription from logicielArmediX to baseDonnees;
        }
    }
}