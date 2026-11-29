package armedixValiderCommandeReapprovisionnement {
    private import armedixParts::*;
    private import ScalarValues::Boolean;

    action def ValiderCommandeReapprovisionnement {
        attribute analysePlanifiee : Boolean;
        attribute ruptureProbable : Boolean;
        attribute stockCessible : Boolean;
        attribute accordsObtenus : Boolean;
        attribute commandeValidee : Boolean;

        action collecterConsommations;
        action calculerPrevision;
        action calculerCouverture;
        action rechercherStockDormant;
        action demanderAccordsTransfert;
        action transfererStock;
        action demanderValidationCommande;
        action transmettreCommande;
        action mettreAJourStock;

        decide decide0;
        decide decide1;
        decide decide2;
        decide decide3;
        merge merge0;
        merge merge1;

        first start;
        succession start if analysePlanifiee then collecterConsommations;
        succession collecterConsommations then calculerPrevision;
        succession calculerPrevision then calculerCouverture;
        succession calculerCouverture then decide0;
        succession decide0 if not ruptureProbable then done;
        succession decide0 if ruptureProbable then rechercherStockDormant;
        succession rechercherStockDormant then decide1;
        succession decide1 if stockCessible then demanderAccordsTransfert;
        succession decide1 if not stockCessible then merge0;
        succession demanderAccordsTransfert then decide2;
        succession decide2 if accordsObtenus then transfererStock;
        succession decide2 if not accordsObtenus then merge0;
        succession transfererStock then merge1;
        succession merge0 then demanderValidationCommande;
        succession demanderValidationCommande then decide3;
        succession decide3 if commandeValidee then transmettreCommande;
        succession decide3 if not commandeValidee then merge1;
        succession transmettreCommande then merge1;
        succession merge1 then mettreAJourStock;
        succession mettreAJourStock then done;
    }

    action validerCommandeReapprovisionnement: ValiderCommandeReapprovisionnement;
}
