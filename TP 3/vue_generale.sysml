package blocs_armedix {

    // ===== Blocs communs (groupe) =====
    part def InterfaceUtilisateur;        // IHM / Ecran : toutes les séquences
    part def LogiqueDelivrance;           // LogicielArmediX / Logiciel : pilote les scénarios
    part def GestionIdentification;       // LecteurCarte : sIdentifier
    part def GestionDroitsAcces;          // BaseDonnees (identifiants, droits, profils) : sIdentifier
    part def GestionStock;                // Stock : preleverMedicament, chargerArmoire
    part def GestionTracabilite;          // Journal : preleverMedicament, chargerArmoire
    part def GestionCompartiments;        // Tiroir / Compartiment : chargerArmoire, preleverMedicament
    part def LectureDatamatrix;           // LecteurDatamatrix : chargerArmoire
    part def ValidationPharmacien;        // PostePharmacien : validerOuRefuserDelivrance
    part def GestionPaiement;             // Carte_Bancaire (vue de contexte) : retirerSesMedicaments
    part def GestionCommunication;        // échanges avec LogicielOfficine, LogicielPUI, DossierPatient, PUI

    // ===== Blocs F1 – anticiper le réapprovisionnement =====
    part def CollecteConsommation;        // F1-1 : collecter les données de consommation et de besoin
    part def PrevisionRupture;            // F1-2 : calculer la prévision de rupture
    part def PropositionCommande;         // F1-3 : proposer la commande, validée par le pharmacien

    // ===== Blocs F2 – repérer et écarter les périmés =====
    part def EnregistrementLotPeremption; 
    part def ControlePeriodique;    
    part def IsolementRebut;            
    part def TracabiliteDestruction;      
}