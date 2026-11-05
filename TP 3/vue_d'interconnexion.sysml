package materiel_armedix {

    // Système étudié (défini dans la vue de contexte)
    private import armedix::parts::ArmediXEvolution;

    // ===== Composants élémentaires de l'armoire =====
    part def StructureTiroirs;
    part def TiroirMotorise;
    part def SerrureElectrique;
    part def CapteurOuverture;
    part def CompartimentRebutVerrouille;   
    part def LecteurCartes;                 // carte Vitale, carte professionnelle, badge
    part def LecteurDatamatrix;
    part def EcranTactile;
    part def TerminalPaiement;
    part def CalculateurEmbarque;
    part def StockageLocal;
    part def ModuleReseau;
    part def AlimentationSecourue;
    part def CapteurTemperature;

    // ===== Modules de l'armoire =====
    part def ModuleDistribution {
        part structure : StructureTiroirs;
        part tiroirs : TiroirMotorise[1..*];
        part serrures : SerrureElectrique[1..*];
        part capteurs : CapteurOuverture[1..*];
        part rebut : CompartimentRebutVerrouille;   // F2 : fermé à la délivrance
    }

    part def ModuleIdentification {
        part lecteurCartes : LecteurCartes;
        part lecteurDatamatrix : LecteurDatamatrix;
    }

    part def ModuleInterface {
        part ecran : EcranTactile;
        part paiement : TerminalPaiement;
    }

    part def ModuleCalcul {
        part calculateur : CalculateurEmbarque;
        part stockage : StockageLocal;     // fonctionnement local en cas de panne réseau
        part reseau : ModuleReseau;
    }

    part def ModuleEnergie {
        part alimentation : AlimentationSecourue;
        part temperature : CapteurTemperature;
    }

    // ===== Vue d'interconnexion de l'armoire =====
    part def ArmoireMateriel {
        part distribution : ModuleDistribution;
        part identification : ModuleIdentification;
        part 'interface' : ModuleInterface;
        part calcul : ModuleCalcul;
        part energie : ModuleEnergie;

        // Alimentation
        connection alimDistribution connect energie to distribution;
        connection alimIdentification connect energie to identification;
        connection alimInterface connect energie to 'interface';
        connection alimCalcul connect energie to calcul;

        // Données, commandes et états
        connection donneesIdentification connect identification to calcul;
        connection affichage connect calcul to 'interface';
        connection saisieUtilisateur connect 'interface' to calcul;
        connection commandeTiroirs connect calcul to distribution;
        connection etatTiroirs connect distribution to calcul;
        connection mesureTemperature connect energie to calcul;
    }

    // ===== Poste de validation du pharmacien =====
    part def OrdinateurPharmacien;
    part def EcranPharmacien;

    part def PosteValidationMateriel {
        part ordinateur : OrdinateurPharmacien;
        part ecran : EcranPharmacien;

        connection affichagePoste connect ordinateur to ecran;
    }

    // ===== Serveur hébergé (HDS) =====
    part def ServeurApplicatif;
    part def BaseDonneesCentrale;
    part def ModulePrevision;               // F1

    part def ServeurHDSMateriel {
        part applicatif : ServeurApplicatif;
        part base : BaseDonneesCentrale;
        part prevision : ModulePrevision;

        connection persistance connect applicatif to base;
        connection donneesPrevision connect base to prevision;
        connection resultatsPrevision connect prevision to applicatif;
    }

    // ===== Système complet : armoire + poste pharmacien + serveur HDS =====
    part def ArchitectureMaterielArmediX :> ArmediXEvolution {
        part armoire : ArmoireMateriel;
        part poste : PosteValidationMateriel;
        part serveur : ServeurHDSMateriel;

        connection liaisonArmoirePoste connect armoire to poste;
        connection liaisonArmoireServeur connect armoire to serveur;
        connection liaisonPosteServeur connect poste to serveur;
    }

    // ===== Instance racine =====
    part architectureArmediX : ArchitectureMaterielArmediX;
}