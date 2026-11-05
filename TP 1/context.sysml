package armedix {
    private import ScalarValues::Boolean;
    package parts {
        /* acteurs */
        part def Professionnel;
        part def Patient;
        part def Pharmacien :> Professionnel;
        part def Preparateur :> Professionnel;
        part def Soignant :> Professionnel;
        part def Technicien;

        /* système étudié et éléments du contexte */
        part def ArmediXEvolution;
        part def CarteIdentification;
        part def Medicament;
        part def LogicielOfficine;
        part def LogicielPUI;
        part def DossierPatient;
        part def ReseauElectrique;
        part def Carte_Bancaire;
    
    }

    private import armedix::parts::*;

    part def Contexte {
        part patient: Patient[*];
        part soignant: Soignant[*];
        part pharmacien: Pharmacien[1..*];
        part preparateur: Preparateur[*];
        part technicien: Technicien[*];
        part armediX: ArmediXEvolution;
        part carteIdentification: CarteIdentification[*];
        part medicament: Medicament[*];
        part logicielOfficine: LogicielOfficine[0..1];
        part logicielPUI: LogicielPUI[0..1];
        part dossierPatient: DossierPatient[0..1];
        part Carte_Bancaire: Carte_Bancaire[0..1];
        part carteProfessionnelle : carteProfessionnelle ;
        part carteVitale : carteVitale ;
        part reseauElectrique: ReseauElectrique;


        flow retire from patient to armediX;   
        flow preleve from soignant to armediX;   
        flow valide from pharmacien to armediX;   
        flow alerte from armediX to pharmacien;   
        flow charge from preparateur to armediX;   
        flow maintient from technicien to armediX;   
        flow presente from carteIdentification to armediX;
        flow transmetOfficine from armediX to logicielOfficine;   
        flow fournitRappels from logicielPUI to armediX;   
        flow transmetPUI from armediX to logicielPUI;   
        flow met_a_jour from armediX to dossierPatient  ;   
        flow alimente from reseauElectrique to armediX;   
        flow presenteCarteProfessionnelle from carteProfessionnelle to armediX; 
        flow presenteCarteVitale from carteVitale to armediX; 
        flow presente from Carte_Bancaire to armediX;
        flow presenteCarteProfessionnelle from carteProfessionnelle to armediX;  
        flow presenteCarteVitale from carteVitale to armediX;   
        connect armediX to medicament;   
        connect armediX to reseauElectrique;
        
    }
}
