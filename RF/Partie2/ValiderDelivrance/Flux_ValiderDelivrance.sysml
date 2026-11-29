package armedixValiderDelivrance {
    private import armedixParts::*;
    private import ScalarValues::Boolean;

    action def ValiderDelivrance {
        attribute pharmacienIdentifie : Boolean;
        attribute delivranceAutorisee : Boolean;

        action envoyerDemandeAuPoste;
        action autoriserDelivrance;
        action afficherVersComptoir;

        decide decide0;

        first start;
        succession start if pharmacienIdentifie then envoyerDemandeAuPoste;
        succession envoyerDemandeAuPoste then decide0;
        succession decide0 if delivranceAutorisee then autoriserDelivrance;
        succession decide0 if not delivranceAutorisee then afficherVersComptoir;
        succession autoriserDelivrance then done;
        succession afficherVersComptoir then done;
    }

    action validerDelivrance: ValiderDelivrance;
}
