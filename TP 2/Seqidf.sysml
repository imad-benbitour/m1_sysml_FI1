package armedix {
    package parts {
        /* composants ajoutés lors de l'exploration des scénarios */
        part def Utilisateur;   /* patient, médecin ou infirmier */
        part def CarteIdentification;
        part def LecteurCarte;
        part def LogicielArmediX;
        part def BaseDonnees;
        part def IHM;
        part def Identifiant;
        part def DroitAcces;
        part def Profil;
        part def MessageIHM;
    }

    private import armedix::parts::*;

    package sequences {
        /* scénario 1 : identifiant non connu, accès refusé */
        occurrence sIdentifierS1 {
            part utilisateur: Utilisateur;
            part lecteurCarte: LecteurCarte;
            part logicielArmediX: LogicielArmediX;
            part baseDonnees: BaseDonnees;
            part ihm: IHM;

            message presenterCarte of CarteIdentification from utilisateur to lecteurCarte;
            message identifiant of Identifiant from lecteurCarte to logicielArmediX;
            message verifierIdentifiant of Identifiant from logicielArmediX to baseDonnees;
            message identifiantInconnu of DroitAcces from baseDonnees to logicielArmediX;
            message afficherAccesRefuse of MessageIHM from logicielArmediX to ihm;
            message accesRefuse from ihm to utilisateur;
        }

        /* scénario 2 : identifiant connu, accès autorisé */
        occurrence sIdentifierS2 {
            part utilisateur: Utilisateur;
            part lecteurCarte: LecteurCarte;
            part logicielArmediX: LogicielArmediX;
            part baseDonnees: BaseDonnees;
            part ihm: IHM;

            message presenterCarte of CarteIdentification from utilisateur to lecteurCarte;
            message identifiant of Identifiant from lecteurCarte to logicielArmediX;
            message verifierIdentifiant of Identifiant from logicielArmediX to baseDonnees;
            message identifiantConnu of Profil from baseDonnees to logicielArmediX;
            message afficherContinuer of MessageIHM from logicielArmediX to ihm;
            message accesAutorise from ihm to utilisateur;
        }
    }
}