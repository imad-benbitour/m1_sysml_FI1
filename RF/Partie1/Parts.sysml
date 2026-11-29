package armedixParts {
    part def Professionnel;
    part def Patient;
    part def Pharmacien :> Professionnel;
    part def Preparateur :> Professionnel;
    part def Soignant :> Professionnel;
    part def CadreSante :> Professionnel;
    part def Technicien;

    part def ArmediXEvolution;
    part def CarteProfessionnelle;
    part def CarteVitale;
    part def CarteBancaire;
    part def Medicament;
    part def LogicielOfficine;
    part def LogicielPUI;
    part def DossierPatient;
    part def PlateformePrevision;
    part def Fournisseur;
    part def BadgeTechnicien;
    part def ArmoireVoisine;
    part def ReseauElectrique;
    part def ReseauInformatique;

    part def Usagers {
        part patient: Patient[0..*];
        part soignant: Soignant[0..*];
    }

    part def EquipePharmacie {
        part pharmacien: Pharmacien[1..*];
        part preparateur: Preparateur[0..*];
    }

    part def Cartes {
        part carteVitale: CarteVitale[0..*];
        part carteProfessionnelle: CarteProfessionnelle[0..*];
        part carteBancaire: CarteBancaire[0..*];
        part badgeTechnicien: BadgeTechnicien[0..*];
    }

    part def SystemesInformation {
        part logicielOfficine: LogicielOfficine[0..1];
        part logicielPUI: LogicielPUI[0..1];
        part dossierPatient: DossierPatient[0..1];
        part plateforme: PlateformePrevision[1];
    }

    part def IHM;
    part def LecteurCarte;
    part def ScannerOrdonnance;
    part def TerminalPaiement;
    part def LecteurDatamatrix;
    part def LogicielArmediX;
    part def BaseDonnees;
    part def PostePharmacien;
    part def PosteCadreSante;
    part def Compartiment;
    part def Tiroir;
    part def Alveole;
    part def CapteurPresence;
    part def CompartimentRebut;
    part def Module;

    part def Identifiant;
    part def DroitAcces;
    part def Profil;
    part def MessageIHM;
    part def Prescription;
    part def Disponibilite;
    part def Decision;
    part def Paiement;
    part def CodeDatamatrix;
    part def LotPeremption;
    part def MouvementStock;
    part def Stock;
    part def Consommation;
    part def Prevision;
    part def PropositionCommande;
    part def Commande;
    part def DemandeTransfert;
    part def FicheBoite;
    part def Presence;
    part def RapportControle;
    part def Lot;
    part def CodeUnique;
    part def Diagnostic;
    part def ResultatTest;
    part def Intervention;
}
