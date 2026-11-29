package armedixMaintenirArmoire {
    private import armedixParts::*;
    private import ScalarValues::Boolean;

    action def MaintenirArmoire {
        attribute technicienIdentifie : Boolean;
        attribute testReussi : Boolean;

        action activerModeMaintenance;
        action lancerDiagnostic;
        action deverrouillerModule;
        action testerModule;
        action afficherEchecTest;
        action desactiverModeMaintenance;
        action tracerIntervention;

        decide decide0;
        merge merge0;

        first start;
        succession start if technicienIdentifie then activerModeMaintenance;
        succession activerModeMaintenance then lancerDiagnostic;
        succession lancerDiagnostic then deverrouillerModule;
        succession deverrouillerModule then merge0;
        succession merge0 then testerModule;
        succession testerModule then decide0;
        succession decide0 if not testReussi then afficherEchecTest;
        succession decide0 if testReussi then desactiverModeMaintenance;
        succession afficherEchecTest then merge0;
        succession desactiverModeMaintenance then tracerIntervention;
        succession tracerIntervention then done;
    }

    action maintenirArmoire: MaintenirArmoire;
}
