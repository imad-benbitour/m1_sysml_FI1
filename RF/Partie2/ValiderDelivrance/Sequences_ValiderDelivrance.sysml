package armedixValiderDelivranceSequences {
    private import armedixParts::*;

    occurrence validerDelivranceS1 {
        part postePharmacien: PostePharmacien;
        part logicielArmediX: LogicielArmediX;
        part ihm: IHM;

        message envoyerPrescription of Prescription from logicielArmediX to postePharmacien;
        message refus of Decision from postePharmacien to logicielArmediX;
        message afficherVersComptoir of MessageIHM from logicielArmediX to ihm;
    }

    occurrence validerDelivranceS2 {
        part postePharmacien: PostePharmacien;
        part logicielArmediX: LogicielArmediX;
        part ihm: IHM;

        message envoyerPrescription of Prescription from logicielArmediX to postePharmacien;
        message validation of Decision from postePharmacien to logicielArmediX;
        message afficherContinuer of MessageIHM from logicielArmediX to ihm;
    }
}
