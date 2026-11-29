package armedixIdentifierUtilisateurSequences {
    private import armedixParts::*;

    occurrence identifierUtilisateurS1 {
        part lecteurCarte: LecteurCarte;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part ihm: IHM;

        message identifiant of Identifiant from lecteurCarte to logicielArmediX;
        message verifierIdentifiant of Identifiant from logicielArmediX to baseDonnees;
        message identifiantInconnu of DroitAcces from baseDonnees to logicielArmediX;
        message afficherAccesRefuse of MessageIHM from logicielArmediX to ihm;
    }

    occurrence identifierUtilisateurS2 {
        part lecteurCarte: LecteurCarte;
        part logicielArmediX: LogicielArmediX;
        part baseDonnees: BaseDonnees;
        part ihm: IHM;

        message identifiant of Identifiant from lecteurCarte to logicielArmediX;
        message verifierIdentifiant of Identifiant from logicielArmediX to baseDonnees;
        message identifiantConnu of Profil from baseDonnees to logicielArmediX;
        message afficherContinuer of MessageIHM from logicielArmediX to ihm;
    }
}
