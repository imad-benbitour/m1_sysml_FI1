package armedix {
    private import ScalarValues::Boolean;

    action chargerArmoire {
        attribute preparateurIdentifie : Boolean;
        attribute datamatrixLisible : Boolean;
        attribute autreBoite : Boolean;

        action deverrouillerTiroirsChargement;      
        action lireDatamatrix;                     
        action enregistrerLotEtPeremption;          
        action afficherSaisieGuidee;                
        action indiquerCompartiment;                
        action verrouillerEtMettreAJourStock;   
        action EngistrerEtMiseAjour;    
        action EngistrerSaisieGuidee;    

        merge merge0;
        merge merge1;
        decide decide0;
        decide decide1;

        first start;
        succession start if preparateurIdentifie then deverrouillerTiroirsChargement;
        succession deverrouillerTiroirsChargement then merge0;
        succession merge0 then lireDatamatrix;
        succession lireDatamatrix then decide0;

        succession decide0 if datamatrixLisible then enregistrerLotEtPeremption;      
        succession decide0 if not datamatrixLisible then afficherSaisieGuidee;        
        succession enregistrerLotEtPeremption then merge1;
        succession afficherSaisieGuidee then EngistrerSaisieGuidee;
        succession EngistrerSaisieGuidee then merge1;

        succession merge1 then indiquerCompartiment;
        succession indiquerCompartiment then EngistrerEtMiseAjour;
        succession EngistrerEtMiseAjour then decide1;

        succession decide1 if autreBoite then merge0;                                 
        succession decide1 if not autreBoite then verrouillerEtMettreAJourStock;     

        succession verrouillerEtMettreAJourStock then done;
    }
}