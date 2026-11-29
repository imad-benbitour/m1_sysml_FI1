package armedixRequirements {
    requirement specificationsArmediX {
        doc /* le système répond aux catégories d'exigences listées ci-dessous */
    }

    requirement fonctions specializes specificationsArmediX {
        doc /* le système doit comprendre les fonctions listées ci-dessous */
    }

    requirement interactionsMaterielles specializes specificationsArmediX {
        doc /* le système doit pouvoir disposer des interactions matérielles listées */
    }

    requirement interactionsLogicielles specializes specificationsArmediX {
        doc /* le système doit échanger avec les logiciels et les personnes listés ci-dessous */
    }

    requirement contraintes specializes specificationsArmediX {
        doc /* le système doit respecter les contraintes ci-dessous */
    }

    requirement normes specializes specificationsArmediX {
        doc /* le système doit respecter les normes et réglementations listées ci-dessous */
    }

    requirement identificationUtilisateur specializes fonctions {
        doc /* tous les utilisateurs doivent s'identifier avant toute action : patient par carte Vitale, soignant, pharmacien et préparateur par carte CPS, technicien par badge de maintenance */
    }

    requirement retraitMedicaments specializes fonctions {
        doc /* (Pharma) le patient doit pouvoir retirer ses médicaments à l'armoire, seulement après validation de la délivrance par un pharmacien */
    }

    requirement validationDelivrance specializes fonctions {
        doc /* (Pharma) le pharmacien doit pouvoir valider ou refuser une délivrance */
    }

    requirement prelevementMedicament specializes fonctions {
        doc /* (Care) un médecin ou un infirmier doit pouvoir prélever un médicament */
    }

    requirement chargementArmoire specializes fonctions {
        doc /* le préparateur ou le pharmacien doit pouvoir charger l'armoire en médicaments */
    }

    requirement anticipationReapprovisionnement specializes fonctions {
        doc /* l'armoire doit prévoir les ruptures et proposer la commande avant qu'elles arrivent */
    }

    requirement detectionRuptures specializes anticipationReapprovisionnement {
        doc /* l'armoire doit signaler au moins 24 h à l'avance 90 % des ruptures évitables */
    }

    requirement horizonPrevision specializes anticipationReapprovisionnement {
        doc /* l'armoire doit prévoir la demande de chaque produit à 24, 48 et 72 h */
    }

    requirement ecartementPerimes specializes fonctions {
        doc /* l'armoire doit repérer les produits périmés ou rappelés et les écarter de la délivrance */
    }

    requirement controleQuotidien specializes ecartementPerimes {
        doc /* l'armoire doit contrôler quantités et dates au moins une fois par 24 h sans bloquer la délivrance */
    }

    requirement blocageProduitEcarte specializes ecartementPerimes {
        doc /* tout produit périmé ou rappelé doit être bloqué à la délivrance, et lui seul */
    }

    requirement delaiRappelLot specializes ecartementPerimes {
        doc /* toutes les boîtes d'un lot rappelé doivent être bloquées moins de 5 min après la saisie du rappel */
    }

    requirement lectureCarteVitale specializes interactionsMaterielles {
        doc /* (Pharma) l'armoire doit pouvoir lire la carte vitale du patient */
    }

    requirement lectureCarteProfessionnelle specializes interactionsMaterielles {
        doc /* l'armoire doit pouvoir lire la carte professionnelle des soignants, pharmaciens et préparateurs */
    }

    requirement paiementCarteBancaire specializes interactionsMaterielles {
        doc /* (Pharma) l'armoire doit pouvoir accepter un paiement par carte bancaire */
    }

    requirement lectureBadgeTechnicien specializes interactionsMaterielles {
        doc /* l'armoire doit pouvoir lire le badge de maintenance du technicien */
    }

    requirement maintenance specializes contraintes {
        doc /* le technicien doit pouvoir remplacer un module de l'armoire sur site en moins de 1 h */
    }

    requirement compatibiliteElectrique specializes interactionsMaterielles {
        doc /* l'armoire doit fonctionner sur le réseau électrique 230 V / 50 Hz */
    }

    requirement lectureLotPeremption specializes interactionsMaterielles {
        doc /* l'armoire doit lire le lot et la date de péremption de chaque boîte chargée (Datamatrix) */
    }

    requirement compartimentRebut specializes interactionsMaterielles {
        doc /* l'armoire doit disposer d'un compartiment de rebut fermé recevant les produits écartés par une goulotte anti-retour */
    }

    requirement transmissionLogicielOfficine specializes interactionsLogicielles {
        doc /* (Pharma) l'armoire doit transmettre les délivrances au logiciel d'officine */
    }

    requirement echangeLogicielPUI specializes interactionsLogicielles {
        doc /* (Care) l'armoire doit échanger avec le logiciel de la PUI (rappels de lots, délivrances) */
    }

    requirement miseAJourDossierPatient specializes interactionsLogicielles {
        doc /* (Care) l'armoire doit mettre à jour le dossier patient */
    }

    requirement alertePharmacien specializes interactionsLogicielles {
        doc /* l'armoire doit pouvoir alerter le pharmacien */
    }

    requirement echangePlateformePrevision specializes interactionsLogicielles {
        doc /* l'armoire doit envoyer ses consommations à la plateforme de prévision et en recevoir la prévision */
    }

    requirement transmissionCommande specializes interactionsLogicielles {
        doc /* l'armoire doit transmettre la commande validée au fournisseur ou à la PUI */
    }

    requirement alerteCadreSante specializes interactionsLogicielles {
        doc /* (Care) l'armoire doit alerter le cadre de santé d'un risque de rupture */
    }

    requirement confidentialiteDonnees specializes contraintes {
        doc /* les données de santé doivent être chiffrées au repos et en transit */
    }

    requirement tracabiliteDelivrances specializes contraintes {
        doc /* chaque délivrance et chaque prélèvement doit être tracé (qui, quoi, quand) */
    }

    requirement disponibiliteArmoire specializes contraintes {
        doc /* l'armoire doit être accessible 24h/24 et 7j/7, avec une disponibilité d'au moins 99,5 % par mois */
    }

    requirement conservationMedicaments specializes contraintes {
        doc /* l'armoire doit conserver les médicaments à une température comprise entre 15°C et 25°C */
    }

    requirement tempsDelivrance specializes retraitMedicaments {
        doc /* (Pharma) la délivrance doit durer moins de 60 s après la validation du pharmacien */
    }

    requirement tempsPrelevement specializes prelevementMedicament {
        doc /* (Care) l'ouverture du compartiment doit intervenir moins de 10 s après l'identification du soignant */
    }

    requirement capacite specializes contraintes {
        doc /* l'armoire doit contenir au moins 1 000 boîtes pour une emprise au sol inférieure à 1 m² */
    }

    requirement validationHumaine specializes contraintes {
        doc /* aucune commande ni aucun transfert ne doit partir sans la validation d'un pharmacien */
    }

    requirement pseudonymisationIndicateurs specializes contraintes {
        doc /* (Care) aucun indicateur ne doit sortir de l'établissement s'il porte sur moins de 5 patients */
    }

    requirement fonctionnementSansReseau specializes contraintes {
        doc /* l'armoire doit garder sa dernière prévision et délivrer pendant 24 h sans réseau */
    }

    requirement accesRebutHabilite specializes contraintes {
        doc /* le compartiment de rebut ne doit s'ouvrir que pour une personne habilitée */
    }

    requirement compatibiliteArmoiresInstallees specializes contraintes {
        doc /* les innovations doivent pouvoir équiper les armoires déjà installées */
    }

    requirement rgpd specializes normes {
        doc /* le traitement des données personnelles respecte le RGPD (règlement UE 2016/679) */
    }

    requirement hebergementDonneesSante specializes normes {
        doc /* les données de santé sont hébergées chez un hébergeur certifié HDS (art. L.1111-8 du code de la santé publique) */
    }

    requirement marquageCE specializes normes {
        doc /* l'armoire respecte les directives basse tension 2014/35/UE et CEM 2014/30/UE (marquage CE) */
    }

    requirement serialisationMedicaments specializes normes {
        doc /* l'armoire vérifie l'identifiant unique des boîtes (règlement délégué UE 2016/161, lutte contre la falsification) */
    }

    requirement paiementSecurise specializes normes {
        doc /* (Pharma) le paiement par carte bancaire respecte la norme PCI DSS */
    }

    requirement lectureCartesSesamVitale specializes normes {
        doc /* la lecture des cartes Vitale et CPS respecte les référentiels SESAM-Vitale */
    }

    requirement bonnesPratiquesDispensation specializes normes {
        doc /* (Pharma) la délivrance respecte les bonnes pratiques de dispensation (arrêté du 28 novembre 2016) */
    }
}
