package armedix {
    package parts {
        /* composants ajoutés lors de l'exploration des scénarios */
        part def PostePharmacien;
        part def Prescription;
        part def Disponibilite;
        part def Decision;
    }

    private import armedix::parts::*;

    package sequences {
        /* scénario 1 : délivrance non autorisée */
        occurrence validerOuRefuserDelivranceS1 {
            part utilisateur: Utilisateur;
            part ihm: IHM;
            part logicielArmediX: LogicielArmediX;
            part postePharmacien: PostePharmacien;
            part pharmacien: Pharmacien;

            message envoyerPrescription of Prescription from logicielArmediX to postePharmacien;
            message afficherDemande of Prescription from postePharmacien to pharmacien;
            message refuser of Decision from pharmacien to postePharmacien;
            message decision of Decision from postePharmacien to logicielArmediX;
            message afficherVersComptoir of MessageIHM from logicielArmediX to ihm;
            message allerAuComptoir from ihm to utilisateur;
        }

        /* scénario 2 : délivrance autorisée */
        occurrence validerOuRefuserDelivranceS2 {
            part utilisateur: Utilisateur;
            part ihm: IHM;
            part logicielArmediX: LogicielArmediX;
            part postePharmacien: PostePharmacien;
            part pharmacien: Pharmacien;

            message envoyerPrescription of Prescription from logicielArmediX to postePharmacien;
            message afficherDemande of Prescription from postePharmacien to pharmacien;
            message valider of Decision from pharmacien to postePharmacien;
            message decision of Decision from postePharmacien to logicielArmediX;
            message afficherContinuer of MessageIHM from logicielArmediX to ihm;
            message Continuer from ihm to utilisateur;
        }
    }
}