package armedixMateriel {
    private import armedixParts::*;

    part def StructureTiroirs;
    part def SerrureElectrique;
    part def CapteurOuverture;
    part def EcranTactile;
    part def CalculateurEmbarque;
    part def StockageLocal;
    part def ModuleReseau;
    part def AlimentationSecourue;
    part def CapteurTemperature;
    part def RegulationThermique;

    part def ModuleDistribution {
        part structure : StructureTiroirs;
        part tiroirs : Tiroir[1..*];
        part serrures : SerrureElectrique[1..*];
        part capteurs : CapteurOuverture[1..*];
        part alveoles : Alveole[1..*];
        part capteursPresence : CapteurPresence[1..*];
        part rebut : CompartimentRebut;
    }

    part def ModuleIdentification {
        part lecteurCarte : LecteurCarte;
        part lecteurDatamatrix : LecteurDatamatrix;
        part scannerOrdonnance : ScannerOrdonnance;
    }

    part def ModuleIHM {
        part ecran : EcranTactile;
        part paiement : TerminalPaiement;
    }

    part def ModuleCalcul {
        part calculateur : CalculateurEmbarque;
        part stockage : StockageLocal;
        part carteReseau : ModuleReseau;
        inout port reseau;

        connect calculateur to stockage;
        connect calculateur to carteReseau;
        connect carteReseau to reseau;
    }

    part def ModuleEnergie {
        part alimentation : AlimentationSecourue;
        part temperature : CapteurTemperature;
        part regulation : RegulationThermique;
        in port secteur;

        connect secteur to alimentation;
        connect temperature to regulation;
    }

    part def ArmoireMateriel :> ArmediXEvolution {
        part distribution : ModuleDistribution;
        part identification : ModuleIdentification;
        part ihm : ModuleIHM;
        part calcul : ModuleCalcul;
        part energie : ModuleEnergie;
        in port alimentationSecteur;
        inout port reseauInformatique;

        connect alimentationSecteur to energie.secteur;
        connect reseauInformatique to calcul.reseau;
        connect energie to distribution;
        connect energie to identification;
        connect energie to ihm;
        connect energie to calcul;
        connect energie.temperature to calcul;
        connect identification to calcul;
        connect calcul to ihm;
        connect calcul to distribution;
    }

    part def OrdinateurPharmacien;
    part def EcranPharmacien;

    part def PosteValidationMateriel :> PostePharmacien {
        part ordinateur : OrdinateurPharmacien;
        part ecran : EcranPharmacien;

        connect ordinateur to ecran;
    }

    part def ServeurApplicatif;
    part def BaseDonneesCentrale;

    part def ServeurPrevision :> PlateformePrevision {
        part applicatif : ServeurApplicatif;
        part base : BaseDonneesCentrale;

        connect applicatif to base;
    }

    part def ArchitectureArmediX {
        part armoire : ArmoireMateriel;
        part poste : PosteValidationMateriel;
        part serveur : ServeurPrevision;

        connect armoire.reseauInformatique to poste;
        connect armoire.reseauInformatique to serveur;
    }

    part architectureArmediX : ArchitectureArmediX;
}
