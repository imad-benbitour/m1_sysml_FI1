package armedixAllocation {
    private import armedixParts::*;
    private import armedixLogique::*;
    private import armedixMateriel::*;

    allocate logicielArmediX to architectureArmediX.armoire;
    allocate logicielPoste to architectureArmediX.poste;
    allocate logicielPlateforme to architectureArmediX.serveur;

    allocate logicielArmediX.ihm to architectureArmediX.armoire.ihm.ecran;
    allocate logicielArmediX.logique to architectureArmediX.armoire.calcul.calculateur;
    allocate logicielArmediX.identification to architectureArmediX.armoire.identification.lecteurCarte;
    allocate logicielArmediX.identification to architectureArmediX.armoire.calcul.calculateur;
    allocate logicielArmediX.compartiments to architectureArmediX.armoire.distribution;
    allocate logicielArmediX.compartiments to architectureArmediX.armoire.calcul.calculateur;
    allocate logicielArmediX.datamatrix to architectureArmediX.armoire.identification.lecteurDatamatrix;
    allocate logicielArmediX.paiement to architectureArmediX.armoire.ihm.paiement;
    allocate logicielArmediX.communication to architectureArmediX.armoire.calcul.carteReseau;
    allocate logicielArmediX.collecte to architectureArmediX.armoire.calcul.calculateur;
    allocate logicielArmediX.enregistrementLot to architectureArmediX.armoire.identification.lecteurDatamatrix;
    allocate logicielArmediX.enregistrementLot to architectureArmediX.armoire.calcul.stockage;
    allocate logicielArmediX.controlePeriodique to architectureArmediX.armoire.calcul.calculateur;
    allocate logicielArmediX.controlePeriodique to architectureArmediX.armoire.distribution.capteursPresence;
    allocate logicielArmediX.isolementRebut to architectureArmediX.armoire.distribution.alveoles;
    allocate logicielArmediX.isolementRebut to architectureArmediX.armoire.distribution.serrures;
    allocate logicielArmediX.isolementRebut to architectureArmediX.armoire.distribution.rebut;
    allocate logicielArmediX.baseDonnees to architectureArmediX.armoire.calcul.stockage;
    allocate logicielArmediX.baseDonnees.droits to architectureArmediX.armoire.calcul.stockage;
    allocate logicielArmediX.baseDonnees.stock to architectureArmediX.armoire.calcul.stockage;
    allocate logicielArmediX.baseDonnees.tracabilite to architectureArmediX.armoire.calcul.stockage;
    allocate logicielArmediX.baseDonnees.tracabiliteDestruction to architectureArmediX.armoire.calcul.stockage;

    allocate logicielPoste.validation to architectureArmediX.poste.ordinateur;
    allocate logicielPoste.validation to architectureArmediX.poste.ecran;
    allocate logicielPoste.propositionCommande to architectureArmediX.poste.ordinateur;

    allocate logicielPlateforme.prevision to architectureArmediX.serveur.applicatif;
    allocate logicielPlateforme.prevision to architectureArmediX.serveur.base;
}
