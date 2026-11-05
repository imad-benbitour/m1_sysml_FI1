package armedix {
    private import ScalarValues::Boolean;
    package parts {
        /* acteurs */
        part def Professionnel;
        part def Patient;
        part def Pharmacien :> Professionnel;
        part def Preparateur :> Professionnel;
        part def Soignant :> Professionnel;
  
        /* contexte */
        part def ArmediXEvolution;
        part def CarteProfessionnelle;
        part def CarteVitale;
        part def Medicament;
    }

    package useCases {
        private import armedix::parts::*;

        actor patient: Patient;
        actor soignant: Soignant;
        actor pharmacien: Pharmacien;
        actor preparateur: Preparateur;

        use case sIdentifier {
            ref actor patient;
            ref actor soignant;
        }

        use case retirerSesMedicaments {
            ref actor patient;
        }

        use case validerOuRefuserDelivrance {
            ref actor pharmacien;
        }

        use case preleverMedicament {
            ref actor soignant;
        }

        use case chargerArmoire {
            ref actor preparateur;
        }
    }
}