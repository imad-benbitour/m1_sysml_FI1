package allocation_armedix {

    private import blocs_armedix::*;
    private import materiel_armedix::*;

    part def AllocationArmediX {

        // ===== Côté fonctionnel (blocs identifiés en séance 2) =====
        part fonctions {
            part interfaceUtilisateur : InterfaceUtilisateur;
            part logique : LogiqueDelivrance;
            part identification : GestionIdentification;
            part droits : GestionDroitsAcces;
            part stock : GestionStock;
            part tracabilite : GestionTracabilite;
            part compartiments : GestionCompartiments;
            part datamatrix : LectureDatamatrix;
            part validation : ValidationPharmacien;
            part paiement : GestionPaiement;
            part communication : GestionCommunication;

            // F1 – anticiper le réapprovisionnement
            part collecte : CollecteConsommation;
            part previsionRupture : PrevisionRupture;
            part propositionCommande : PropositionCommande;

            // F2 – repérer et écarter les périmés
            part enregistrementLot : EnregistrementLotPeremption;
            part controlePeriodique : ControlePeriodique;
            part isolementRebut : IsolementRebut;
            part tracabiliteDestruction : TracabiliteDestruction;
        }

        // ===== Côté matériel =====
        part materiel : ArchitectureMaterielArmediX;

        // ===== Allocations =====
        // InterfaceUtilisateur
        allocate fonctions.interfaceUtilisateur to materiel.armoire.'interface'.ecran;

        // LogiqueDelivrance
        allocate fonctions.logique to materiel.armoire.calcul.calculateur;
        allocate fonctions.logique to materiel.serveur.applicatif;

        // GestionIdentification
        allocate fonctions.identification to materiel.armoire.identification.lecteurCartes;
        allocate fonctions.identification to materiel.armoire.calcul.calculateur;

        // GestionDroitsAcces
        allocate fonctions.droits to materiel.armoire.calcul.stockage;
        allocate fonctions.droits to materiel.serveur.base;

        // GestionStock
        allocate fonctions.stock to materiel.armoire.calcul.stockage;
        allocate fonctions.stock to materiel.serveur.base;

        // GestionTracabilite
        allocate fonctions.tracabilite to materiel.armoire.calcul.stockage;
        allocate fonctions.tracabilite to materiel.serveur.base;

        // GestionCompartiments
        allocate fonctions.compartiments to materiel.armoire.distribution;
        allocate fonctions.compartiments to materiel.armoire.calcul.calculateur;

        // LectureDatamatrix
        allocate fonctions.datamatrix to materiel.armoire.identification.lecteurDatamatrix;

        // ValidationPharmacien
        allocate fonctions.validation to materiel.poste.ordinateur;
        allocate fonctions.validation to materiel.poste.ecran;

        // GestionPaiement
        allocate fonctions.paiement to materiel.armoire.'interface'.paiement;

        // GestionCommunication
        allocate fonctions.communication to materiel.armoire.calcul.reseau;
        allocate fonctions.communication to materiel.serveur.applicatif;

        // F1 – anticiper le réapprovisionnement
        allocate fonctions.collecte to materiel.armoire.calcul.calculateur;
        allocate fonctions.collecte to materiel.serveur.base;
        allocate fonctions.previsionRupture to materiel.serveur.prevision;
        allocate fonctions.propositionCommande to materiel.serveur.applicatif;
        allocate fonctions.propositionCommande to materiel.poste.ordinateur;

        // F2 – repérer et écarter les périmés
        allocate fonctions.enregistrementLot to materiel.armoire.identification.lecteurDatamatrix;
        allocate fonctions.enregistrementLot to materiel.armoire.calcul.stockage;
        allocate fonctions.controlePeriodique to materiel.armoire.calcul.calculateur;
        allocate fonctions.isolementRebut to materiel.armoire.distribution.rebut;
        allocate fonctions.isolementRebut to materiel.armoire.distribution.serrures;
        allocate fonctions.tracabiliteDestruction to materiel.armoire.calcul.stockage;
        allocate fonctions.tracabiliteDestruction to materiel.serveur.base;
    }
}