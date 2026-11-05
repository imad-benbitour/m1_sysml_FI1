package SequencePrelevement {

    part def Soignant;
    part def Ecran;
    part def Logiciel;
    part def Stock;
    part def Compartiment;
    part def Journal;
    part def PUI;

    // ---------- S1 : nominal ----------
    part s1Nominal {
        part soignant : Soignant;
        part ecran : Ecran;
        part logiciel : Logiciel;
        part stock : Stock;
        part compartiment : Compartiment;
        part journal : Journal;

        message saisirPrescription from soignant to ecran;
        message transmettrePrescription from ecran to logiciel;
        message verifierDisponibilite from logiciel to stock;
        message reponseDisponible from stock to logiciel;
        message enregistrerPrelevement from logiciel to journal;
        message ouvrir from logiciel to compartiment;
        message boiteRetiree from compartiment to logiciel;
        message mettreAJourStock from logiciel to stock;
        message verrouiller from logiciel to compartiment;
        message afficherConfirmation from logiciel to ecran;
    }

    // ---------- S2 : médicament indisponible ----------
    part s2Indisponible {
        part soignant : Soignant;
        part ecran : Ecran;
        part logiciel : Logiciel;
        part stock : Stock;
        part pui : PUI;

        message saisirPrescription from soignant to ecran;
        message transmettrePrescription from ecran to logiciel;
        message verifierDisponibilite from logiciel to stock;
        message reponseIndisponible from stock to logiciel;
        message afficherIndisponible from logiciel to ecran;
        message demandeUrgente from logiciel to pui;
    }

    // ---------- S3 : prescription invalide / droits insuffisants ----------
    part s3Refus {
        part soignant : Soignant;
        part ecran : Ecran;
        part logiciel : Logiciel;
        part journal : Journal;

        message saisirPrescription from soignant to ecran;
        message transmettrePrescription from ecran to logiciel;
        message refuserPrelevement from logiciel to ecran;
        message enregistrerTentative from logiciel to journal;
    }

    // ---------- S4 : blocage mécanique ----------

    // ---------- S5 : compartiment non refermé ----------

    // ---------- S6 : panne réseau ----------

    // ---------- S7 : annulation ----------
    part s7Annulation {
        part soignant : Soignant;
        part ecran : Ecran;
        part logiciel : Logiciel;

        message saisirPrescription from soignant to ecran;
        message annuler from soignant to ecran;
        message abandonner from ecran to logiciel;
        message afficherAccueil from logiciel to ecran;
    }
}