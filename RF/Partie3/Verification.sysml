package armedixTracabilite {

    package conception {
        private import armedixRequirements::*;
        private import armedixMateriel::*;

        satisfy specificationsArmediX by architectureArmediX.armoire;
        satisfy interactionsMaterielles by architectureArmediX.armoire;
        satisfy interactionsLogicielles by architectureArmediX.armoire.calcul;

        satisfy lectureCarteVitale by architectureArmediX.armoire.identification.lecteurCarte;
        satisfy lectureCarteProfessionnelle by architectureArmediX.armoire.identification.lecteurCarte;
        satisfy lectureBadgeTechnicien by architectureArmediX.armoire.identification.lecteurCarte;
        satisfy paiementCarteBancaire by architectureArmediX.armoire.ihm.paiement;
        satisfy compatibiliteElectrique by architectureArmediX.armoire.energie.alimentation;
        satisfy lectureLotPeremption by architectureArmediX.armoire.identification.lecteurDatamatrix;
        satisfy compartimentRebut by architectureArmediX.armoire.distribution.rebut;

        satisfy transmissionLogicielOfficine by architectureArmediX.armoire.calcul.carteReseau;
        satisfy echangeLogicielPUI by architectureArmediX.armoire.calcul.carteReseau;
        satisfy miseAJourDossierPatient by architectureArmediX.armoire.calcul.carteReseau;
        satisfy alertePharmacien by architectureArmediX.armoire.calcul.carteReseau;
        satisfy alertePharmacien by architectureArmediX.poste.ecran;
        satisfy echangePlateformePrevision by architectureArmediX.armoire.calcul.carteReseau;
        satisfy echangePlateformePrevision by architectureArmediX.serveur.applicatif;
        satisfy transmissionCommande by architectureArmediX.armoire.calcul.carteReseau;
        satisfy alerteCadreSante by architectureArmediX.armoire.calcul.carteReseau;
    }

    package recette {
        private import armedixRequirements::*;

        verification fonctionsVerifiees {
            doc /* recette globale : chaque cas d'utilisation est joué avec le client sur un site pilote */
            verify fonctions;
        }
        verification essaiIdentification {
            doc /* Essai : identification d'un patient (carte Vitale), d'un soignant (CPS) et d'un technicien (badge) ; refus d'un identifiant inconnu. */
            verify identificationUtilisateur;
        }
        verification essaiRetrait {
            doc /* Essai (Pharma) : parcours patient complet en officine, ouverture du seul compartiment validé, délivrance en moins de 60 s après la validation du pharmacien. */
            verify retraitMedicaments;
            verify tempsDelivrance;
        }
        verification essaiValidationPharmacien {
            doc /* Essai (Pharma) : aucune ouverture sans décision du pharmacien ; refus affiché vers le comptoir. */
            verify validationDelivrance;
        }
        verification essaiPrelevement {
            doc /* Essai (Care) : prélèvement par un soignant sur prescription valide, compartiment ouvert en moins de 10 s ; refus si prescription invalide ; demande urgente à la PUI si stock vide. */
            verify prelevementMedicament;
            verify tempsPrelevement;
        }
        verification essaiChargement {
            doc /* Essai : chargement de boîtes avec Datamatrix lisible et illisible (saisie guidée), stock mis à jour. */
            verify chargementArmoire;
        }
        verification essaiPrevision {
            doc /* Essai : historique de consommation simulé ; prévision à 24, 48 et 72 h ; au moins 90 % des ruptures évitables signalées 24 h à l'avance. */
            verify anticipationReapprovisionnement;
            verify detectionRuptures;
            verify horizonPrevision;
        }
        verification essaiPeremption {
            doc /* Essai : boîtes avec dates proches, contrôle au moins une fois par 24 h, verrouillage du seul produit périmé, lot rappelé bloqué en moins de 5 min. */
            verify ecartementPerimes;
            verify controleQuotidien;
            verify blocageProduitEcarte;
            verify delaiRappelLot;
        }
    }

    package controle {
        private import armedixRequirements::*;

        verification contraintesControlees {
            doc /* contrôle global des contraintes */
            verify contraintes;
        }
        verification normesControlees {
            doc /* contrôle global de la conformité réglementaire */
            verify normes;
        }
        verification inspectionMaintenance {
            doc /* Inspection : accès technicien aux modules, remplacement d'un tiroir et d'une serrure sur site en moins de 1 h. */
            verify maintenance;
        }
        verification analyseConfidentialite {
            doc /* Analyse : chiffrement des données au repos et en transit, pseudonymisation, test d'intrusion sur l'armoire et le serveur. */
            verify confidentialiteDonnees;
            verify rgpd;
        }
        verification essaiTracabilite {
            doc /* Essai : chaque délivrance, prélèvement, chargement et vidage du rebut retrouvé dans le journal avec qui, quoi, quand. */
            verify tracabiliteDelivrances;
        }
        verification essaiDisponibilite {
            doc /* Essai : fonctionnement continu sur un mois, disponibilité d'au moins 99,5 % ; panne réseau simulée avec mode local puis resynchronisation. */
            verify disponibiliteArmoire;
        }
        verification essaiTemperature {
            doc /* Essai : relevé de température interne pendant 72 h, maintien entre 15 °C et 25 °C par la régulation, alerte hors plage. */
            verify conservationMedicaments;
        }
        verification controleCapacite {
            doc /* Contrôle : au moins 1 000 boîtes rangées pour une emprise au sol inférieure à 1 m². */
            verify capacite;
        }
        verification essaiValidationHumaine {
            doc /* Essai : 0 commande et 0 transfert envoyés sans validation d'un pharmacien. */
            verify validationHumaine;
        }
        verification analysePseudonymisation {
            doc /* Analyse (Care) : aucun indicateur transmis à la plateforme s'il porte sur moins de 5 patients. */
            verify pseudonymisationIndicateurs;
        }
        verification essaiSansReseau {
            doc /* Essai : réseau coupé pendant 24 h, dernière prévision conservée et délivrance maintenue. */
            verify fonctionnementSansReseau;
        }
        verification essaiAccesRebut {
            doc /* Essai : ouverture du rebut refusée à toute personne non habilitée. */
            verify accesRebutHabilite;
        }
        verification inspectionRetrofit {
            doc /* Inspection : montage des modules F1 et F2 sur une armoire déjà installée. */
            verify compatibiliteArmoiresInstallees;
        }
        verification inspectionHDS {
            doc /* Inspection : certificat HDS de l'hébergeur et contrat de sous-traitance. */
            verify hebergementDonneesSante;
        }
        verification essaiMarquageCE {
            doc /* Essai : essais basse tension et CEM en laboratoire (230 V / 50 Hz), constitution du dossier technique CE. */
            verify marquageCE;
        }
        verification essaiSerialisation {
            doc /* Essai : lecture du Datamatrix et vérification de l'identifiant unique auprès du répertoire national. */
            verify serialisationMedicaments;
        }
        verification essaiPaiement {
            doc /* Essai (Pharma) : paiement par carte bancaire de test, transaction acceptée et refusée ; audit PCI DSS du terminal. */
            verify paiementSecurise;
        }
        verification essaiLectureCartes {
            doc /* Essai : lecture de cartes Vitale et CPS de test selon les référentiels SESAM-Vitale, taux de lecture supérieur à 99 %. */
            verify lectureCartesSesamVitale;
        }
        verification analyseDispensation {
            doc /* Analyse (Pharma) : revue du parcours patient avec l'Ordre des pharmaciens et l'ARS (bonnes pratiques de dispensation). */
            verify bonnesPratiquesDispensation;
        }
    }
}
