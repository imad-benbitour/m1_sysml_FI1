package armedix {
    private import ScalarValues::Boolean;

    action validerOuRefuserDelivrance {
        attribute delivranceAutorisee : Boolean;

        action envoyerPrescriptionEtDisponibilite;   /* action 1 : vers le poste du pharmacien */
        action recevoirDecision;                     /* action 2 */
        action poursuivreProcessusClient;            /* action 3 */
        action afficherVersComptoir;                 /* action 4 */

        decide decide0;

        first start;
        succession start then envoyerPrescriptionEtDisponibilite;
        succession envoyerPrescriptionEtDisponibilite then recevoirDecision;
        succession recevoirDecision then decide0;

        succession decide0 if delivranceAutorisee then poursuivreProcessusClient;      /* alternative 1 : autorisé */
        succession decide0 if not delivranceAutorisee then afficherVersComptoir;      /* alternative 2 : non autorisé */

        succession poursuivreProcessusClient then done;
        succession afficherVersComptoir then done;
    }
}