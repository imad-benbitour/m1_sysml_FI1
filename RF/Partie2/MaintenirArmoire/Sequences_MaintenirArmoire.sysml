package armedixMaintenirArmoireSequences {
    private import armedixParts::*;

    occurrence maintenirArmoireS1 {
        part ihm: IHM;
        part logicielArmediX: LogicielArmediX;
        part module: Module;
        part baseDonnees: BaseDonnees;

        message demanderMaintenance from ihm to logicielArmediX;
        message afficherModeMaintenance of MessageIHM from logicielArmediX to ihm;
        message lancerDiagnostic from logicielArmediX to module;
        message diagnostic of Diagnostic from module to logicielArmediX;
        message afficherDiagnostic of Diagnostic from logicielArmediX to ihm;
        message deverrouiller from logicielArmediX to module;
        message demanderTest from ihm to logicielArmediX;
        message tester from logicielArmediX to module;
        message resultatTest of ResultatTest from module to logicielArmediX;
        message verrouiller from logicielArmediX to module;
        message afficherFinMaintenance of MessageIHM from logicielArmediX to ihm;
        message tracerIntervention of Intervention from logicielArmediX to baseDonnees;
    }

    occurrence maintenirArmoireS2 {
        part ihm: IHM;
        part logicielArmediX: LogicielArmediX;
        part module: Module;
        part baseDonnees: BaseDonnees;

        message demanderMaintenance from ihm to logicielArmediX;
        message afficherModeMaintenance of MessageIHM from logicielArmediX to ihm;
        message lancerDiagnostic from logicielArmediX to module;
        message diagnostic of Diagnostic from module to logicielArmediX;
        message afficherDiagnostic of Diagnostic from logicielArmediX to ihm;
        message deverrouiller from logicielArmediX to module;
        message demanderTest from ihm to logicielArmediX;
        message tester from logicielArmediX to module;
        message resultatEchec of ResultatTest from module to logicielArmediX;
        message afficherEchecTest of MessageIHM from logicielArmediX to ihm;
        message demanderTest2 from ihm to logicielArmediX;
        message tester2 from logicielArmediX to module;
        message resultatTest of ResultatTest from module to logicielArmediX;
        message verrouiller from logicielArmediX to module;
        message afficherFinMaintenance of MessageIHM from logicielArmediX to ihm;
        message tracerIntervention of Intervention from logicielArmediX to baseDonnees;
    }
}
