package armedixLogique {
    private import armedixParts::*;

    /* blocs communs, issus des lignes de vie du TP2 */
    part def LogiqueDelivrance;            /* LogicielArmediX : pilote retirerSesMedicaments, preleverMedicament, validerDelivrance */
    part def GestionIdentification;        /* LecteurCarte : identifierUtilisateur */
    part def GestionDroitsAcces;           /* BaseDonnees (identifiants, droits, profils) : identifierUtilisateur */
    part def GestionStock;                 /* BaseDonnees (stock) : preleverMedicament, chargerArmoire */
    part def GestionTracabilite;           /* BaseDonnees (mouvements tracés) : chargerArmoire, maintenirArmoire */
    part def GestionCompartiments;         /* Compartiment, Tiroir : chargerArmoire, preleverMedicament */
    part def LectureDatamatrix;            /* LecteurDatamatrix : chargerArmoire */
    part def ValidationPharmacien;         /* PostePharmacien : validerDelivrance */
    part def GestionPaiement;              /* TerminalPaiement : retirerSesMedicaments */
    part def GestionCommunication;         /* échanges avec LogicielOfficine, LogicielPUI, DossierPatient */

    /* F1 : validerCommandeReapprovisionnement */
    part def CollecteConsommation;         /* F1-1 : collecter les consommations */
    part def PrevisionRupture;             /* F1-2 : PlateformePrevision calcule la prévision */
    part def GestionPropositionCommande;   /* F1-3 : proposer la commande, validée sur le PostePharmacien */

    /* F2 : retirerProduitsEcartes */
    part def EnregistrementLotPeremption;  /* LecteurDatamatrix : lot et date au chargement */
    part def ControlePeriodique;           /* CapteurPresence, Alveole : contrôle planifié */
    part def IsolementRebut;               /* Alveole, CompartimentRebut : verrouillage et évacuation */
    part def TracabiliteDestruction;       /* BaseDonnees : traçabilité du vidage du rebut */

    /* logiciels hors armoire */
    part def LogicielPoste;
    part def LogicielPlateforme;

    part logicielArmediX : LogicielArmediX {
        part logique : LogiqueDelivrance;
        part ihm : IHM;
        part identification : GestionIdentification;
        part compartiments : GestionCompartiments;
        part datamatrix : LectureDatamatrix;
        part paiement : GestionPaiement;
        part communication : GestionCommunication;
        part collecte : CollecteConsommation;
        part enregistrementLot : EnregistrementLotPeremption;
        part controlePeriodique : ControlePeriodique;
        part isolementRebut : IsolementRebut;
        part baseDonnees : BaseDonnees {
            part droits : GestionDroitsAcces;
            part stock : GestionStock;
            part tracabilite : GestionTracabilite;
            part tracabiliteDestruction : TracabiliteDestruction;
        }
    }

    part logicielPoste : LogicielPoste {
        part validation : ValidationPharmacien;
        part propositionCommande : GestionPropositionCommande;
    }

    part logicielPlateforme : LogicielPlateforme {
        part prevision : PrevisionRupture;
    }
}
