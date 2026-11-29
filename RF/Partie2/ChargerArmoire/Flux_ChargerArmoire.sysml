package armedixChargerArmoire {
    private import armedixParts::*;
    private import ScalarValues::Boolean;

    action def ChargerArmoire {
        attribute preparateurIdentifie : Boolean;
        attribute datamatrixLisible : Boolean;
        attribute autreBoite : Boolean;

        action deverrouillerTiroirsChargement;
        action lireDatamatrix;
        action enregistrerLotEtPeremption;
        action afficherSaisieGuidee;
        action enregistrerSaisieGuidee;
        action indiquerCompartiment;
        action mettreAJourStock;
        action verrouillerTiroirs;
        action tracerChargement;

        decide decide0;
        decide decide1;
        merge merge0;
        merge merge1;

        first start;
        succession start if preparateurIdentifie then deverrouillerTiroirsChargement;
        succession deverrouillerTiroirsChargement then merge0;
        succession merge0 then lireDatamatrix;
        succession lireDatamatrix then decide0;
        succession decide0 if datamatrixLisible then enregistrerLotEtPeremption;
        succession decide0 if not datamatrixLisible then afficherSaisieGuidee;
        succession enregistrerLotEtPeremption then merge1;
        succession afficherSaisieGuidee then enregistrerSaisieGuidee;
        succession enregistrerSaisieGuidee then merge1;
        succession merge1 then indiquerCompartiment;
        succession indiquerCompartiment then mettreAJourStock;
        succession mettreAJourStock then decide1;
        succession decide1 if autreBoite then merge0;
        succession decide1 if not autreBoite then verrouillerTiroirs;
        succession verrouillerTiroirs then tracerChargement;
        succession tracerChargement then done;
    }

    action chargerArmoire: ChargerArmoire;
}
