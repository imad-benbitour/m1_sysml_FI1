package armedixChargerArmoireSequences {
    private import armedixParts::*;

    occurrence chargerArmoireS1 {
        part ihm: IHM;
        part lecteurDatamatrix: LecteurDatamatrix;
        part logicielArmediX: LogicielArmediX;
        part tiroir: Tiroir;
        part baseDonnees: BaseDonnees;

        message demarrerChargement from ihm to logicielArmediX;
        message deverrouiller from logicielArmediX to tiroir;
        message codeLu of CodeDatamatrix from lecteurDatamatrix to logicielArmediX;
        message enregistrerLot of LotPeremption from logicielArmediX to baseDonnees;
        message afficherCompartiment of Compartiment from logicielArmediX to ihm;
        message boiteRangee from ihm to logicielArmediX;
        message mettreAJourStock of MouvementStock from logicielArmediX to baseDonnees;
        message finChargement from ihm to logicielArmediX;
        message verrouiller from logicielArmediX to tiroir;
        message tracerChargement of MouvementStock from logicielArmediX to baseDonnees;
        message afficherChargementTermine of MessageIHM from logicielArmediX to ihm;
    }

    occurrence chargerArmoireS2 {
        part ihm: IHM;
        part lecteurDatamatrix: LecteurDatamatrix;
        part logicielArmediX: LogicielArmediX;
        part tiroir: Tiroir;
        part baseDonnees: BaseDonnees;

        message demarrerChargement from ihm to logicielArmediX;
        message deverrouiller from logicielArmediX to tiroir;
        message codeIllisible from lecteurDatamatrix to logicielArmediX;
        message afficherSaisieGuidee of MessageIHM from logicielArmediX to ihm;
        message lotSaisi of LotPeremption from ihm to logicielArmediX;
        message enregistrerSaisie of LotPeremption from logicielArmediX to baseDonnees;
        message afficherCompartiment of Compartiment from logicielArmediX to ihm;
        message boiteRangee from ihm to logicielArmediX;
        message mettreAJourStock of MouvementStock from logicielArmediX to baseDonnees;
        message finChargement from ihm to logicielArmediX;
        message verrouiller from logicielArmediX to tiroir;
        message tracerChargement of MouvementStock from logicielArmediX to baseDonnees;
        message afficherChargementTermine of MessageIHM from logicielArmediX to ihm;
    }
}
