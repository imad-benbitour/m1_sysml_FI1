package armedix {
    private import ScalarValues::Boolean;
    private import armedix::parts::*;

    action preleverMedicament {
        attribute stockDisponible : Boolean;
        attribute prelevementAutorise : Boolean;
        attribute paiementfail : Boolean;

        action lireOrdonnance;                  /* action 1 */
        action verifierDroitEtStock;            /* action 2 */
        action recevoirValidationPharmacien;    /* action 3 */
        action recevoirPaiement;                /* action 4 */
        action ouvrirCompartiment;              /* action 5 */
        action cloturerEtMettreAJour;           /* action 6 */
        action afficherVersComptoir;            /* action 7 */
        action afficherRupture;                 /* action 8 */
        action afficherpaiementFail;            /* action 9 */

        decide decide0;
        decide decide1;
        decide decide2;
        merge merge0;

        first start;
        succession start then lireOrdonnance;
        succession lireOrdonnance then verifierDroitEtStock;
        succession verifierDroitEtStock then decide0;

        succession decide0 if stockDisponible then recevoirValidationPharmacien;
        succession decide0 if not stockDisponible then afficherRupture;

        succession recevoirValidationPharmacien then decide1;
        succession decide1 if not prelevementAutorise then afficherVersComptoir;
        succession decide1 if prelevementAutorise then merge0;
        succession merge0 then recevoirPaiement;

        succession recevoirPaiement then decide2;
        succession decide2 if not paiementfail then ouvrirCompartiment;
        succession decide2 if paiementfail then afficherpaiementFail;


        
        succession ouvrirCompartiment then cloturerEtMettreAJour;

        succession cloturerEtMettreAJour then done;
        succession afficherVersComptoir then done;
        succession afficherRupture then done;
        succession afficherpaiementFail then merge0;
    }
}