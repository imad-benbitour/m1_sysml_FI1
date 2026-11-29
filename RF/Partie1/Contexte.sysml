package armedixContexte {
    private import armedixParts::*;

    part def Contexte {
        part armediX: ArmediXEvolution; /* comment */
        part usagers: Usagers;
        part equipePharmacie: EquipePharmacie;
        part cadreSante: CadreSante[0..1];
        part technicien: Technicien[0..*];
        part cartes: Cartes;
        part medicament: Medicament[0..*];
        part systemesInformation: SystemesInformation;
        part fournisseur: Fournisseur[0..*];
        part armoireVoisine: ArmoireVoisine[0..*];
        part reseauElectrique: ReseauElectrique;
        part reseauInformatique: ReseauInformatique;

        flow retire from usagers.patient to armediX;
        flow preleve from usagers.soignant to armediX;
        flow presenteCarte from cartes to armediX;
        flow paie from cartes.carteBancaire to armediX;
        flow valide from equipePharmacie.pharmacien to armediX;
        flow alerte from armediX to equipePharmacie.pharmacien;
        flow charge from equipePharmacie.preparateur to armediX;
        flow videRebut from equipePharmacie.preparateur to armediX;
        flow videRebutPharmacien from equipePharmacie.pharmacien to armediX;
        flow alerteRupture from armediX to cadreSante;
        flow accordeTransfert from cadreSante to armediX;
        flow maintient from technicien to armediX;
        flow transmetDelivrances from armediX to systemesInformation.logicielOfficine;
        flow fournitRappels from systemesInformation.logicielPUI to armediX;
        flow metAJour from armediX to systemesInformation.dossierPatient;
        flow transmetConsommations from armediX to systemesInformation.plateforme;
        flow fournitPrevision from systemesInformation.plateforme to armediX;
        flow transmetCommande from armediX to fournisseur;
        flow demandeTransfert from armediX to armoireVoisine;
        flow cedeStock from armoireVoisine to armediX;
        flow alimente from reseauElectrique to armediX;
        connect armediX to medicament;
        connect armediX to reseauInformatique;
    }
}
