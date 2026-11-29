package armedixIdentifierUtilisateur {
    private import armedixParts::*;
    private import ScalarValues::Boolean;

    action def IdentifierUtilisateur {
        attribute identifiantConnu : Boolean;

        action detecterCarteOuBadge;
        action lireIdentifiant;
        action verifierDroitAcces;
        action afficherMessageRefus;
        action determinerProfil;
        action afficherContinuer;

        decide decide0;

        first start;
        succession start then detecterCarteOuBadge;
        succession detecterCarteOuBadge then lireIdentifiant;
        succession lireIdentifiant then verifierDroitAcces;
        succession verifierDroitAcces then decide0;
        succession decide0 if not identifiantConnu then afficherMessageRefus;
        succession decide0 if identifiantConnu then determinerProfil;
        succession determinerProfil then afficherContinuer;
        succession afficherContinuer then done;
        succession afficherMessageRefus then done;
    }

    action identifierUtilisateur: IdentifierUtilisateur;
}
