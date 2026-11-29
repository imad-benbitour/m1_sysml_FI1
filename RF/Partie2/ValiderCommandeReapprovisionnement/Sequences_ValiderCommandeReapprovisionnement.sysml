package armedixValiderCommandeReapprovisionnementSequences {
    private import armedixParts::*;

    occurrence validerCommandeReapprovisionnementS1 {
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part plateformePrevision: PlateformePrevision;

        message lireStockValide from logicielArmediX to baseDonnees;
        message stockValide of Stock from baseDonnees to logicielArmediX;
        message envoyerConsommations of Consommation from logicielArmediX to plateformePrevision;
        message prevision of Prevision from plateformePrevision to logicielArmediX;
    }

    occurrence validerCommandeReapprovisionnementS2 {
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part plateformePrevision: PlateformePrevision;
        part armoireVoisine: ArmoireVoisine;
        part postePharmacien: PostePharmacien;
        part logicielPUI: LogicielPUI;

        message lireStockValide from logicielArmediX to baseDonnees;
        message stockValide of Stock from baseDonnees to logicielArmediX;
        message envoyerConsommations of Consommation from logicielArmediX to plateformePrevision;
        message prevision of Prevision from plateformePrevision to logicielArmediX;
        message demanderStockCessible of Stock from logicielArmediX to armoireVoisine;
        message aucunStockCessible of Disponibilite from armoireVoisine to logicielArmediX;
        message proposerCommande of PropositionCommande from logicielArmediX to postePharmacien;
        message validation of Decision from postePharmacien to logicielArmediX;
        message transmettreCommande of Commande from logicielArmediX to logicielPUI;
        message mettreAJour of Commande from logicielArmediX to baseDonnees;
    }

    occurrence validerCommandeReapprovisionnementS3 {
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part plateformePrevision: PlateformePrevision;
        part armoireVoisine: ArmoireVoisine;
        part postePharmacien: PostePharmacien;

        message lireStockValide from logicielArmediX to baseDonnees;
        message stockValide of Stock from baseDonnees to logicielArmediX;
        message envoyerConsommations of Consommation from logicielArmediX to plateformePrevision;
        message prevision of Prevision from plateformePrevision to logicielArmediX;
        message demanderStockCessible of Stock from logicielArmediX to armoireVoisine;
        message aucunStockCessible of Disponibilite from armoireVoisine to logicielArmediX;
        message proposerCommande of PropositionCommande from logicielArmediX to postePharmacien;
        message refus of Decision from postePharmacien to logicielArmediX;
        message mettreAJour of Decision from logicielArmediX to baseDonnees;
    }

    occurrence validerCommandeReapprovisionnementS4 {
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part plateformePrevision: PlateformePrevision;
        part armoireVoisine: ArmoireVoisine;
        part posteCadreSante: PosteCadreSante;
        part postePharmacien: PostePharmacien;

        message lireStockValide from logicielArmediX to baseDonnees;
        message stockValide of Stock from baseDonnees to logicielArmediX;
        message envoyerConsommations of Consommation from logicielArmediX to plateformePrevision;
        message prevision of Prevision from plateformePrevision to logicielArmediX;
        message demanderStockCessible of Stock from logicielArmediX to armoireVoisine;
        message stockCessible of Disponibilite from armoireVoisine to logicielArmediX;
        message demanderAccord of DemandeTransfert from logicielArmediX to posteCadreSante;
        message accord of Decision from posteCadreSante to logicielArmediX;
        message demanderValidation of DemandeTransfert from logicielArmediX to postePharmacien;
        message validation of Decision from postePharmacien to logicielArmediX;
        message ouvrirCompartiment from logicielArmediX to armoireVoisine;
        message transfertEffectue of Stock from armoireVoisine to logicielArmediX;
        message mettreAJour of Stock from logicielArmediX to baseDonnees;
    }

    occurrence validerCommandeReapprovisionnementS5 {
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part plateformePrevision: PlateformePrevision;
        part armoireVoisine: ArmoireVoisine;
        part posteCadreSante: PosteCadreSante;
        part postePharmacien: PostePharmacien;
        part logicielPUI: LogicielPUI;

        message lireStockValide from logicielArmediX to baseDonnees;
        message stockValide of Stock from baseDonnees to logicielArmediX;
        message envoyerConsommations of Consommation from logicielArmediX to plateformePrevision;
        message prevision of Prevision from plateformePrevision to logicielArmediX;
        message demanderStockCessible of Stock from logicielArmediX to armoireVoisine;
        message stockCessible of Disponibilite from armoireVoisine to logicielArmediX;
        message demanderAccord of DemandeTransfert from logicielArmediX to posteCadreSante;
        message refusAccord of Decision from posteCadreSante to logicielArmediX;
        message proposerCommande of PropositionCommande from logicielArmediX to postePharmacien;
        message validation of Decision from postePharmacien to logicielArmediX;
        message transmettreCommande of Commande from logicielArmediX to logicielPUI;
        message mettreAJour of Commande from logicielArmediX to baseDonnees;
    }
}
