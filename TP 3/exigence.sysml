package verification_armedix {

    private import armedix::parts::ArmediXEvolution;
    private import armedix::requirements::*;
    private import materiel_armedix::*;

    part architecture : ArchitectureMaterielArmediX;

    // =====================================================================
    // 1. Satisfaction : c'est le système complet (architecture) qui satisfait
    //    les exigences. Le commentaire indique les blocs matériels concernés.
    // =====================================================================

    // ---- Exigences fonctionnelles (extraites des cas d'utilisation)
    satisfy armedix::requirements::identificationUtilisateur by architecture;  // armoire.identification.lecteurCartes, armoire.calcul
    satisfy armedix::requirements::retraitMedicaments        by architecture;  // armoire.distribution, armoire.interface
    satisfy armedix::requirements::validationDelivrance      by architecture;  // poste, armoire.calcul.reseau
    satisfy armedix::requirements::prelevementMedicament     by architecture;  // armoire.distribution, armoire.calcul
    satisfy armedix::requirements::chargementArmoire         by architecture;  // armoire.identification.lecteurDatamatrix, armoire.distribution

    // ---- Interactions avec les éléments du contexte
    satisfy armedix::requirements::lectureCarteVitale            by architecture;  // armoire.identification.lecteurCartes
    satisfy armedix::requirements::lectureCarteProfessionnelle   by architecture;  // armoire.identification.lecteurCartes
    satisfy armedix::requirements::paiementCarteBancaire         by architecture;  // armoire.interface.paiement
    satisfy armedix::requirements::alertePharmacien              by architecture;  // poste, armoire.calcul.reseau
    satisfy armedix::requirements::transmissionLogicielOfficine  by architecture;  // armoire.calcul.reseau, serveur.applicatif
    satisfy armedix::requirements::echangeLogicielPUI            by architecture;  // armoire.calcul.reseau, serveur.applicatif
    satisfy armedix::requirements::miseAJourDossierPatient       by architecture;  // serveur.applicatif
    satisfy armedix::requirements::maintenanceTechnicien         by architecture;  // armoire entière (accès technicien)
    satisfy armedix::requirements::compatibiliteElectrique       by architecture;  // armoire.energie.alimentation

    // ---- Contraintes
    satisfy armedix::requirements::confidentialiteDonnees   by architecture;  // serveur (HDS), armoire.calcul.reseau
    satisfy armedix::requirements::tracabiliteDelivrances   by architecture;  // armoire.calcul.stockage, serveur.base
    satisfy armedix::requirements::disponibiliteArmoire     by architecture;  // armoire.energie.alimentation, armoire.calcul.stockage
    satisfy armedix::requirements::conservationMedicaments  by architecture;  // armoire.energie.temperature

    // ---- Normes et réglementations
    satisfy armedix::requirements::rgpd                         by architecture;  // serveur, armoire.calcul
    satisfy armedix::requirements::hebergementDonneesSante      by architecture;  // serveur (HDS)
    satisfy armedix::requirements::marquageCE                   by architecture;  // armoire entière
    satisfy armedix::requirements::serialisationMedicaments     by architecture;  // armoire.identification.lecteurDatamatrix
    satisfy armedix::requirements::paiementSecurise             by architecture;  // armoire.interface.paiement
    satisfy armedix::requirements::lectureCartesSesamVitale     by architecture;  // armoire.identification.lecteurCartes
    // bonnesPratiquesDispensation : pas de bloc dédié, vérifiée par analyse (voir ci-dessous).

    // =====================================================================
    // 2. Vérification : procédures de test, d'analyse ou d'inspection
    // =====================================================================

    // ---- Fonctionnelles
    verification def EssaiIdentification {
        doc /* Essai : identification d'un patient (carte Vitale) et d'un soignant (badge) ; refus d'un identifiant inconnu. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::identificationUtilisateur; }
    }
    verification def EssaiRetrait {
        doc /* Essai : parcours patient complet en officine, ouverture du seul compartiment validé. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::retraitMedicaments; }
    }
    verification def EssaiValidationPharmacien {
        doc /* Essai : aucune ouverture sans décision du pharmacien ; refus affiché vers le comptoir. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::validationDelivrance; }
    }
    verification def EssaiPrelevement {
        doc /* Essai : prélèvement par un soignant sur prescription valide ; refus si prescription invalide ; signalement si stock vide. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::prelevementMedicament; }
    }
    verification def EssaiChargement {
        doc /* Essai : chargement de boîtes avec Datamatrix lisible et illisible (saisie guidée), stock mis à jour. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::chargementArmoire; }
    }

    // ---- Interactions avec le contexte
    verification def EssaiLectureCartes {
        doc /* Essai : lecture de cartes Vitale et de cartes professionnelles de test (CPS), taux de lecture supérieur à 99 %. */
        subject systeme : ArmediXEvolution;
        objective {
            verify armedix::requirements::lectureCarteVitale;
            verify armedix::requirements::lectureCarteProfessionnelle;
            verify armedix::requirements::lectureCartesSesamVitale;
        }
    }
    verification def EssaiPaiement {
        doc /* Essai : paiement par carte bancaire de test, transaction acceptée et refusée ; audit PCI DSS du terminal. */
        subject systeme : ArmediXEvolution;
        objective {
            verify armedix::requirements::paiementCarteBancaire;
            verify armedix::requirements::paiementSecurise;
        }
    }
    verification def EssaiAlerte {
        doc /* Essai : alerte reçue sur le poste du pharmacien en moins de 10 s après l'événement. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::alertePharmacien; }
    }
    verification def EssaiInteroperabilite {
        doc /* Essai : échanges avec un logiciel d'officine, un logiciel de PUI et un dossier patient de test (délivrances, rappels de lots). */
        subject systeme : ArmediXEvolution;
        objective {
            verify armedix::requirements::transmissionLogicielOfficine;
            verify armedix::requirements::echangeLogicielPUI;
            verify armedix::requirements::miseAJourDossierPatient;
        }
    }
    verification def InspectionMaintenance {
        doc /* Inspection : accès technicien aux modules, remplacement d'un tiroir et d'une serrure sur site. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::maintenanceTechnicien; }
    }
    verification def EssaiAlimentation {
        doc /* Essai : fonctionnement sur 230 V / 50 Hz, puis coupure électrique et ouverture de secours. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::compatibiliteElectrique; }
    }

    // ---- Contraintes
    verification def AnalyseConfidentialite {
        doc /* Analyse : chiffrement des liaisons, pseudonymisation, test d'intrusion sur l'armoire et le serveur. */
        subject systeme : ArmediXEvolution;
        objective {
            verify armedix::requirements::confidentialiteDonnees;
            verify armedix::requirements::rgpd;
        }
    }
    verification def EssaiTracabilite {
        doc /* Essai : chaque délivrance, prélèvement et chargement retrouvé dans le journal avec qui, quoi, quand. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::tracabiliteDelivrances; }
    }
    verification def EssaiDisponibilite {
        doc /* Essai : fonctionnement continu 7 jours, panne réseau simulée avec mode local puis resynchronisation. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::disponibiliteArmoire; }
    }
    verification def EssaiTemperature {
        doc /* Essai : relevé de température interne pendant 72 h, maintien entre 15 °C et 25 °C, alerte hors plage. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::conservationMedicaments; }
    }

    // ---- Normes
    verification def InspectionHDS {
        doc /* Inspection : certificat HDS de l'hébergeur et contrat de sous-traitance. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::hebergementDonneesSante; }
    }
    verification def EssaiMarquageCE {
        doc /* Essai : essais basse tension et CEM en laboratoire, constitution du dossier technique CE. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::marquageCE; }
    }
    verification def EssaiSerialisation {
        doc /* Essai : lecture du Datamatrix et vérification de l'identifiant unique auprès du répertoire national. */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::serialisationMedicaments; }
    }
    verification def AnalyseDispensation {
        doc /* Analyse : revue du parcours patient avec l'Ordre des pharmaciens et l'ARS (bonnes pratiques de dispensation). */
        subject systeme : ArmediXEvolution;
        objective { verify armedix::requirements::bonnesPratiquesDispensation; }
    }

    // =====================================================================
    //    d'ArmediX Evolution, absentes de la vue générale des exigences.
    // =====================================================================

    package complementsEvolution {

        /* F1 – anticiper le réapprovisionnement */
        requirement <'EI1'> previsionRupture {
            doc /* F1 : l'armoire doit calculer chaque nuit une prévision de rupture
                   par médicament, à partir de la consommation passée et des
                   prescriptions connues, et alerter si une rupture est prévue sous 48 h. */
        }
        requirement <'EI2'> validationCommande {
            doc /* F1 : aucune commande ne doit être passée sans validation
                   du pharmacien ; la proposition peut être validée, modifiée ou refusée. */
        }

        /* F2 – repérer et écarter les périmés */
        requirement <'EI3'> enregistrementLotPeremption {
            doc /* F2 : le lot et la date de péremption de chaque boîte doivent être
                   enregistrés au chargement, par Datamatrix ou saisie guidée. */
        }
        requirement <'EI4'> controlePeriodique {
            doc /* F2 : l'armoire doit contrôler ses quantités et ses dates au moins
                   une fois par 24 h et immédiatement après un rappel de lot. */
        }
        requirement <'EI5'> isolementRebut {
            doc /* F2 : un produit périmé ou rappelé doit être verrouillé aussitôt,
                   puis placé dans le compartiment de rebut fermé à la délivrance. */
        }
        requirement <'EI6'> tracabiliteDestruction {
            doc /* F2 : le vidage du rebut par une personne habilitée et la destruction
                   des produits doivent être tracés. */
        }
    }

    satisfy complementsEvolution::previsionRupture           by architecture;  // serveur.prevision, serveur.base
    satisfy complementsEvolution::validationCommande         by architecture;  // poste.ordinateur, serveur.applicatif
    satisfy complementsEvolution::enregistrementLotPeremption by architecture; // armoire.identification.lecteurDatamatrix, armoire.calcul.stockage
    satisfy complementsEvolution::controlePeriodique         by architecture;  // armoire.calcul.calculateur
    satisfy complementsEvolution::isolementRebut             by architecture;  // armoire.distribution.rebut, armoire.distribution.serrures
    satisfy complementsEvolution::tracabiliteDestruction     by architecture;  // armoire.calcul.stockage, serveur.base

    verification def EssaiPrevision {
        doc /* Essai : historique de consommation simulé, rupture prévue détectée au moins 48 h avant, 0 commande sans validation. */
        subject systeme : ArmediXEvolution;
        objective {
            verify complementsEvolution::previsionRupture;
            verify complementsEvolution::validationCommande;
        }
    }
    verification def EssaiPeremption {
        doc /* Essai : boîtes avec dates proches, contrôle nocturne, verrouillage du produit périmé,
               rebut inaccessible à la délivrance, journal de destruction complet. */
        subject systeme : ArmediXEvolution;
        objective {
            verify complementsEvolution::enregistrementLotPeremption;
            verify complementsEvolution::controlePeriodique;
            verify complementsEvolution::isolementRebut;
            verify complementsEvolution::tracabiliteDestruction;
        }
    }
}