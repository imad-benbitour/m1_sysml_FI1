package armedixUseCases {
    private import armedixParts::*;
    private import armedixRequirements::*;

    actor professionnel: Professionnel;
    actor patient: Patient;
    actor soignant: Soignant ::> professionnel;
    actor pharmacien: Pharmacien ::> professionnel;
    actor preparateur: Preparateur ::> professionnel;
    actor cadreSante: CadreSante ::> professionnel;
    actor technicien: Technicien;

    use case retirerSesMedicaments {
        ref actor patient;
        require retraitMedicaments;
    }

    use case validerDelivrance {
        ref actor pharmacien;
        require validationDelivrance;
    }

    use case preleverMedicament {
        ref actor soignant;
        require prelevementMedicament;
    }

    use case chargerArmoire {
        ref actor preparateur;
        ref actor pharmacien;
        require chargementArmoire;
    }

    use case maintenirArmoire {
        ref actor technicien;
        require maintenance;
    }

    use case validerCommandeReapprovisionnement {
        ref actor pharmacien;
        ref actor cadreSante;
        require anticipationReapprovisionnement;
    }

    use case retirerProduitsEcartes {
        ref actor preparateur;
        ref actor pharmacien;
        require ecartementPerimes;
    }
}
