package armedix {
    package parts {

        part def Utilisateur;   /* patient, médecin, infirmier ou préparateur */
        part def Preparateur :> Utilisateur;
        part def CarteIdentification;
        part def LecteurCarte;
        part def LogicielArmediX;
        part def BaseDonnees;
        part def IHM;
        part def Identifiant;
        part def DroitAcces;
        part def Profil;
        part def MessageIHM;

        /* composants ajoutés pour chargerArmoire */
        part def LecteurDatamatrix;
        part def Tiroir;
        part def Boite;
        part def CodeDatamatrix;
        part def LotPeremption;
        part def Compartiment;
        part def MouvementStock;
    }

    private import armedix::parts::*;

    package sequences {
        /* scénario 1 : Datamatrix lisible */
        occurrence chargerArmoireS1 {
            part preparateur: Preparateur;
            part ihm: IHM;
            part logicielArmediX: LogicielArmediX;
            part tiroir: Tiroir;
            part lecteurDatamatrix: LecteurDatamatrix;
            part baseDonnees: BaseDonnees;

            message demanderChargement from preparateur to ihm;
            message demarrerChargement from ihm to logicielArmediX;
            message deverrouiller from logicielArmediX to tiroir;
            message presenterBoite of Boite from preparateur to lecteurDatamatrix;
            message codeLu of CodeDatamatrix from lecteurDatamatrix to logicielArmediX;
            message enregistrerLot of LotPeremption from logicielArmediX to baseDonnees;
            message afficherCompartiment of Compartiment from logicielArmediX to ihm;
            message compartimentIndique of Compartiment from ihm to preparateur;
            message confirmerRangement from preparateur to ihm;
            message boiteRangee from ihm to logicielArmediX;
            message mettreAJourStock of MouvementStock from logicielArmediX to baseDonnees;
            message terminerChargement from preparateur to ihm;
            message finChargement from ihm to logicielArmediX;
            message verrouiller from logicielArmediX to tiroir;
            message tracerChargement of MouvementStock from logicielArmediX to baseDonnees;
            message afficherChargementTermine of MessageIHM from logicielArmediX to ihm;
            message chargementTermine from ihm to preparateur;
        }

        /* scénario 2 : Datamatrix absent ou illisible, saisie guidée */
        occurrence chargerArmoireS2 {
            part preparateur: Preparateur;
            part ihm: IHM;
            part logicielArmediX: LogicielArmediX;
            part tiroir: Tiroir;
            part lecteurDatamatrix: LecteurDatamatrix;
            part baseDonnees: BaseDonnees;

            message demanderChargement from preparateur to ihm;
            message demarrerChargement from ihm to logicielArmediX;
            message deverrouiller from logicielArmediX to tiroir;
            message presenterBoite of Boite from preparateur to lecteurDatamatrix;
            message codeIllisible from lecteurDatamatrix to logicielArmediX;
            message afficherSaisieGuidee of MessageIHM from logicielArmediX to ihm;           
            message formulaireSaisie from ihm to preparateur;
            message saisirLotEtPeremption of LotPeremption from preparateur to ihm;
            message lotSaisi of LotPeremption from ihm to logicielArmediX;
            message enregistrerSaisie of LotPeremption from logicielArmediX to baseDonnees;         
            message afficherCompartiment of Compartiment from logicielArmediX to ihm;              
            message compartimentIndique of Compartiment from ihm to preparateur;
            message confirmerRangement from preparateur to ihm;
            message boiteRangee from ihm to logicielArmediX;
            message mettreAJourStock of MouvementStock from logicielArmediX to baseDonnees;         
            message terminerChargement from preparateur to ihm;                                     
            message finChargement from ihm to logicielArmediX;
            message verrouiller from logicielArmediX to tiroir;                                     
            message tracerChargement of MouvementStock from logicielArmediX to baseDonnees;
            message afficherChargementTermine of MessageIHM from logicielArmediX to ihm;
            message chargementTermine from ihm to preparateur;
        }
    }
}