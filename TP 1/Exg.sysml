package armedix {
    package requirements {
        /* exigences extraites des cas d'utilisation */
        requirement identificationUtilisateur specializes fonctions {
            doc /* le patient et le soignant doivent pouvoir s'identifier auprès de l'armoire à l'aide de leur carte */
        }

        requirement retraitMedicaments specializes fonctions {
            doc /* le patient doit pouvoir retirer ses médicaments à l'armoire */
        }

        requirement validationDelivrance specializes fonctions {
            doc /* le pharmacien doit pouvoir valider ou refuser une délivrance */
        }

        requirement prelevementMedicament specializes fonctions {
            doc /* un médecin ou un infirmier doit pouvoir prélever un médicament */
        }

        requirement chargementArmoire specializes fonctions {
            doc /* le préparateur doit pouvoir charger l'armoire en médicaments */
        }

        /* exigences extraites des interactions avec les éléments de contexte */
        requirement lectureCarteVitale specializes interactionsMaterielles {
            doc /* l'armoire doit pouvoir lire la carte vitale du patient */
        }

        requirement lectureCarteProfessionnelle specializes interactionsMaterielles {
            doc /* l'armoire doit pouvoir lire la carte professionnelle des soignants, pharmaciens et préparateurs */
        }

        requirement paiementCarteBancaire specializes interactionsMaterielles {
            doc /* l'armoire doit pouvoir accepter un paiement par carte bancaire */
        }

        requirement alertePharmacien specializes interactionsMaterielles {
            doc /* l'armoire doit pouvoir alerter le pharmacien */
        }

        requirement transmissionLogicielOfficine specializes interactionsMaterielles {
            doc /* l'armoire doit transmettre les délivrances au logiciel d'officine */
        }

        requirement echangeLogicielPUI specializes interactionsMaterielles {
            doc /* l'armoire doit échanger avec le logiciel de la PUI (rappels de lots, délivrances) */
        }

        requirement miseAJourDossierPatient specializes interactionsMaterielles {
            doc /* l'armoire doit mettre à jour le dossier patient */
        }

        requirement maintenanceTechnicien specializes interactionsMaterielles {
            doc /* l'armoire doit pouvoir être maintenue par un technicien */
        }

        requirement compatibiliteElectrique specializes interactionsMaterielles {
            doc /* le système est compatible avec le réseau électrique du pays de l'utilisateur */
        }

        /* exigences de contraintes */
        requirement confidentialiteDonnees specializes contraintes {
            doc /* les données de santé des patients doivent rester confidentielles et sécurisées */
        }

        requirement tracabiliteDelivrances specializes contraintes {
            doc /* chaque délivrance et chaque prélèvement doit être tracé (qui, quoi, quand) */
        }

        requirement disponibiliteArmoire specializes contraintes {
            doc /* l'armoire doit être accessible 24h/24 et 7j/7 */
        }

        requirement conservationMedicaments specializes contraintes {
            doc /* l'armoire doit conserver les médicaments à une température comprise entre 15°C et 25°C */
        }

        /* exigences créées pour regrouper l'ensemble de manière hiérarchique */
        requirement  fonctions specializes specificationsArmediX {
            doc /* le système doit comprendre les fonctions listées ci-dessous */
        }

        requirement  interactionsMaterielles specializes specificationsArmediX {
            doc /* le système doit pouvoir disposer des interactions matérielles listées */
        }

        requirement  contraintes specializes specificationsArmediX {
            doc /* le système doit respecter les contraintes ci-dessous */
        }

        requirement specificationsArmediX {
            doc /* le système répond aux catégories d'exigences listées ci-dessous */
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
            doc /* le paiement par carte bancaire respecte la norme PCI DSS */
        }
        requirement lectureCartesSesamVitale specializes normes {
            doc /* la lecture des cartes Vitale et CPS respecte les référentiels SESAM-Vitale */
        }
        requirement bonnesPratiquesDispensation specializes normes {
            doc /* la délivrance respecte les bonnes pratiques de dispensation (arrêté du 28 novembre 2016) */
        }
        requirement  normes specializes specificationsArmediX {
            doc /* le système doit respecter les normes et réglementations listées ci-dessous */
        }
    }
        
}