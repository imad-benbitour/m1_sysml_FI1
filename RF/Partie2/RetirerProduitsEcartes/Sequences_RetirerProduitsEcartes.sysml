package armedixRetirerProduitsEcartesSequences {
    private import armedixParts::*;

    occurrence retirerProduitsEcartesS1 {
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part capteurPresence: CapteurPresence;
        part alveole: Alveole;
        part compartimentRebut: CompartimentRebut;
        part postePharmacien: PostePharmacien;

        message lireFiches from logicielArmediX to baseDonnees;
        message fiches of FicheBoite from baseDonnees to logicielArmediX;
        message lirePresence from logicielArmediX to capteurPresence;
        message presence of Presence from capteurPresence to logicielArmediX;
        message lirePresence2 from logicielArmediX to capteurPresence;
        message presence2 of Presence from capteurPresence to logicielArmediX;
        message verrouiller from logicielArmediX to alveole;
        message ouvrirFondBasculant from logicielArmediX to alveole;
        message deposer of Medicament from alveole to compartimentRebut;
        message alveoleVide of Presence from capteurPresence to logicielArmediX;
        message mettreAJour of FicheBoite from logicielArmediX to baseDonnees;
        message envoyerRapport of RapportControle from logicielArmediX to postePharmacien;
    }

    occurrence retirerProduitsEcartesS2 {
        part postePharmacien: PostePharmacien;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part alveole: Alveole;
        part compartimentRebut: CompartimentRebut;

        message saisirRappel of Lot from postePharmacien to logicielArmediX;
        message chercherBoitesDuLot of Lot from logicielArmediX to baseDonnees;
        message boitesConcernees of FicheBoite from baseDonnees to logicielArmediX;
        message verrouiller from logicielArmediX to alveole;
        message demanderConfirmation of RapportControle from logicielArmediX to postePharmacien;
        message confirmation of Decision from postePharmacien to logicielArmediX;
        message ouvrirFondBasculant from logicielArmediX to alveole;
        message deposer of Medicament from alveole to compartimentRebut;
        message mettreAJour of FicheBoite from logicielArmediX to baseDonnees;
    }

    occurrence retirerProduitsEcartesS3 {
        part postePharmacien: PostePharmacien;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part alveole: Alveole;

        message saisirRappel of Lot from postePharmacien to logicielArmediX;
        message chercherBoitesDuLot of Lot from logicielArmediX to baseDonnees;
        message boitesConcernees of FicheBoite from baseDonnees to logicielArmediX;
        message verrouiller from logicielArmediX to alveole;
        message demanderConfirmation of RapportControle from logicielArmediX to postePharmacien;
        message annulation of Decision from postePharmacien to logicielArmediX;
        message deverrouiller from logicielArmediX to alveole;
        message mettreAJour of FicheBoite from logicielArmediX to baseDonnees;
    }

    occurrence retirerProduitsEcartesS4 {
        part ihm: IHM;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part compartimentRebut: CompartimentRebut;

        message code of CodeUnique from ihm to logicielArmediX;
        message verifierCodeEtRole of CodeUnique from logicielArmediX to baseDonnees;
        message codeValide of DroitAcces from baseDonnees to logicielArmediX;
        message deverrouiller from logicielArmediX to compartimentRebut;
        message rebutFerme from compartimentRebut to logicielArmediX;
        message tracerVidage of CodeUnique from logicielArmediX to baseDonnees;
    }

    occurrence retirerProduitsEcartesS5 {
        part ihm: IHM;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;

        message code of CodeUnique from ihm to logicielArmediX;
        message verifierCodeEtRole of CodeUnique from logicielArmediX to baseDonnees;
        message codeInvalide of DroitAcces from baseDonnees to logicielArmediX;
        message afficherAccesRefuse of MessageIHM from logicielArmediX to ihm;
    }
}
