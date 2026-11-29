package armedixRetirerProduitsEcartes {
    private import armedixParts::*;
    private import ScalarValues::Boolean;

    action def RetirerProduitsEcartes {
        attribute controlePlanifie : Boolean;
        attribute rappelSaisi : Boolean;
        attribute vidageDemande : Boolean;
        attribute produitEcarte : Boolean;
        attribute autresAlveoles : Boolean;
        attribute rappelConfirme : Boolean;
        attribute habilitationValide : Boolean;

        action lireAlveoleSuivante;
        action comparerDateEtPresence;
        action verrouillerAlveole;
        action evacuerVersRebut;
        action mettreAJourFiche;
        action envoyerRapport;

        action rechercherBoitesDuLot;
        action verrouillerBoitesDuLot;
        action demanderConfirmationPharmacien;
        action evacuerBoitesDuLot;
        action deverrouillerBoitesDuLot;
        action mettreAJourFichesDuLot;

        action verifierHabilitation;
        action deverrouillerRebut;
        action tracerVidage;
        action afficherAccesRefuse;

        decide decide0;
        decide decide1;
        decide decide2;
        decide decide3;
        decide decide4;
        merge merge0;
        merge merge1;
        merge merge2;

        first start;
        succession start then decide0;
        succession decide0 if controlePlanifie then merge0;
        succession decide0 if rappelSaisi then rechercherBoitesDuLot;
        succession decide0 if vidageDemande then verifierHabilitation;

        succession merge0 then lireAlveoleSuivante;
        succession lireAlveoleSuivante then comparerDateEtPresence;
        succession comparerDateEtPresence then decide1;
        succession decide1 if produitEcarte then verrouillerAlveole;
        succession decide1 if not produitEcarte then merge1;
        succession verrouillerAlveole then evacuerVersRebut;
        succession evacuerVersRebut then mettreAJourFiche;
        succession mettreAJourFiche then merge1;
        succession merge1 then decide2;
        succession decide2 if autresAlveoles then merge0;
        succession decide2 if not autresAlveoles then envoyerRapport;
        succession envoyerRapport then done;

        succession rechercherBoitesDuLot then verrouillerBoitesDuLot;
        succession verrouillerBoitesDuLot then demanderConfirmationPharmacien;
        succession demanderConfirmationPharmacien then decide3;
        succession decide3 if rappelConfirme then evacuerBoitesDuLot;
        succession decide3 if not rappelConfirme then deverrouillerBoitesDuLot;
        succession evacuerBoitesDuLot then merge2;
        succession deverrouillerBoitesDuLot then merge2;
        succession merge2 then mettreAJourFichesDuLot;
        succession mettreAJourFichesDuLot then done;

        succession verifierHabilitation then decide4;
        succession decide4 if habilitationValide then deverrouillerRebut;
        succession decide4 if not habilitationValide then afficherAccesRefuse;
        succession deverrouillerRebut then tracerVidage;
        succession tracerVidage then done;
        succession afficherAccesRefuse then done;
    }

    action retirerProduitsEcartes: RetirerProduitsEcartes;
}
