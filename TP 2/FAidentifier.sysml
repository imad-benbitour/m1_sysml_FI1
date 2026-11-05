package armedix {
    private import ScalarValues::Boolean;

    action sIdentifier {
        attribute identifiantConnu : Boolean;

        action detecterCarteOuBadge;   /* début : détection de la carte Vitale ou du badge */
        action lireIdentifiant;        /* action 1 */
        action verifierDroitAcces;     /* action 2 */
        action afficherMessageRefus;   /* action 3 */
        action determinerProfil;       /* action 4 : client, médecin ou infirmier */
        action afficherContinuer;      /* action 5 */

        decide decide0;

        first start;
        succession start then detecterCarteOuBadge;
        succession detecterCarteOuBadge then lireIdentifiant;
        succession lireIdentifiant then verifierDroitAcces;
        succession verifierDroitAcces then decide0;

        succession decide0 if not identifiantConnu then afficherMessageRefus;   /* alternative 1 : identifiant non connu */
        succession decide0 if identifiantConnu then determinerProfil;           /* alternative 2 : succès */

        succession determinerProfil then afficherContinuer;
        succession afficherContinuer then done;
        succession afficherMessageRefus then done;
    }
}