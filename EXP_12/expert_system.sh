#!/bin/bash

display_header() {
    echo "-------------------------------------------"
    echo "      SIMPLE MEDICAL EXPERT SYSTEM"
    echo "-------------------------------------------"
 
}

get_symptoms() {
    echo "Enter your symptoms (separated by space):"
    echo "Example: fever cough sore throat"
    read -r user_input
    symptoms=$(echo "$user_input" | tr 'A-Z' 'a-z')
}

evaluate_rules() {
    local matched=false
    echo
    echo " RECOMMENDATIONS "

    # RULE 1: Fever
    if [[ "$symptoms" == *"fever"* ]]; then
        echo "- Fever detected."
        echo "  Recommendation:"
        echo "   • Rest and drink plenty of fluids."
        echo "   • Medication (example): Paracetamol (e.g., 500 mg) as per label/doctor’s advice."
        matched=true
        echo
    fi

    # RULE 2: Sore throat
    if [[ "$symptoms" == *"sore throat"* ]] || [[ "$symptoms" == *"throat pain"* ]]; then
        echo "- Sore throat detected."
        echo "  Recommendation:"
        echo "   • Gargle with warm saltwater 2–3 times a day."
        echo "   • Medication (example): Lozenges (e.g., Strepsils) as directed on the pack."
        matched=true
        echo
    fi

    # RULE 3: Cough + congestion (together)
    if [[ "$symptoms" == *"cough"* ]] && ([[ "$symptoms" == *"congestion"* ]] || [[ "$symptoms" == *"cold"* ]]); then
        echo "- Cough with congestion detected."
        echo "  Recommendation:"
        echo "   • Drink warm fluids and inhale steam (with care)."
        echo "   • Medication (example): Cough syrup with expectorant (e.g., ambroxol-based) as per label/doctor."
        matched=true
        echo
    fi

    # RULE 4: Only cough (no congestion)
    if [[ "$symptoms" == *"cough"* ]] && [[ "$symptoms" != *"congestion"* ]] && [[ "$symptoms" != *"cold"* ]]; then
        echo "- Cough detected."
        echo "  Recommendation:"
        echo "   • Sip warm water frequently, avoid dust/smoke."
        echo "   • Medication (example): Cough syrup with dextromethorphan (dry cough) as indicated on label/doctor."
        matched=true
        echo
    fi

    # RULE 5: Headache
    if [[ "$symptoms" == *"headache"* ]]; then
        echo "- Headache detected."
        echo "  Recommendation:"
        echo "   • Rest in a quiet, dark room; reduce screen time."
        echo "   • Medication (example): Paracetamol or ibuprofen as per package instructions/doctor."
        matched=true
        echo
    fi

    # RULE 6: Body pain / muscle pain
    if [[ "$symptoms" == *"body pain"* ]] || [[ "$symptoms" == *"bodyache"* ]] || [[ "$symptoms" == *"muscle pain"* ]]; then
        echo "- Body or muscle pain detected."
        echo "  Recommendation:"
        echo "   • Take rest and avoid heavy physical activity."
        echo "   • Medication (example): NSAID like ibuprofen or diclofenac (tablet/gel) as per doctor’s advice."
        matched=true
        echo
    fi

    # RULE 7: Cold / runny nose / sneezing
    if [[ "$symptoms" == *"cold"* ]] || [[ "$symptoms" == *"runny nose"* ]] || [[ "$symptoms" == *"sneezing"* ]]; then
        echo "- Common cold–like symptoms detected."
        echo "  Recommendation:"
        echo "   • Stay warm; drink warm water/tea."
        echo "   • Medication (example): Antihistamine (e.g., cetirizine) and saline nasal spray as per instructions/doctor."
        matched=true
        echo
    fi

    # RULE 8: Nausea
    if [[ "$symptoms" == *"nausea"* ]] || [[ "$symptoms" == *"feeling like vomiting"* ]]; then
        echo "- Nausea detected."
        echo "  Recommendation:"
        echo "   • Eat light, bland food and avoid oily/spicy meals."
        echo "   • Medication (example): Antiemetic like ondansetron/domperidone only on doctor’s advice."
        matched=true
        echo
    fi

    # RULE 9: Vomiting
    if [[ "$symptoms" == *"vomiting"* ]]; then
        echo "- Vomiting detected."
        echo "  Recommendation:"
        echo "   • Take small sips of ORS or clear fluids frequently."
        echo "   • Avoid solid food until vomiting reduces."
        echo "   • Medication (example): Antiemetic (e.g., ondansetron) strictly as prescribed by a doctor."
        matched=true
        echo
    fi

    # RULE 10: Diarrhea
    if [[ "$symptoms" == *"diarrhea"* ]] || [[ "$symptoms" == *"loose motion"* ]]; then
        echo "- Diarrhea detected."
        echo "  Recommendation:"
        echo "   • Drink ORS regularly to prevent dehydration."
        echo "   • Eat light food like khichdi/bananas."
        echo "   • Medication (example): ORS solution is primary; use anti-diarrheal (e.g., racecadotril/loperamide) only on doctor’s advice."
        matched=true
        echo
    fi

    # RULE 11: Stomach / abdominal pain
    if [[ "$symptoms" == *"stomach pain"* ]] || [[ "$symptoms" == *"abdominal pain"* ]]; then
        echo "- Stomach/abdominal pain detected."
        echo "  Recommendation:"
        echo "   • Avoid heavy, spicy, or oily food; drink warm water."
        echo "   • Medication (example): Antacid (e.g., gelusil-type) for acidity; antispasmodic only with medical advice."
        matched=true
        echo
    fi

    # RULE 12: Emergency symptoms (breathing difficulty / chest pain)
    if [[ "$symptoms" == *"breathing difficulty"* ]] || [[ "$symptoms" == *"shortness of breath"* ]] || [[ "$symptoms" == *"chest pain"* ]]; then
        echo "- Serious symptom detected (breathing difficulty / chest pain)."
        echo "  EMERGENCY RECOMMENDATION:"
        echo "   • Seek immediate medical help or go to the nearest hospital."
        echo "   • Do NOT rely on home treatment or over-the-counter medication for this."
        matched=true
        echo
    fi

    # Fallback if no rules matched
    if [[ "$matched" == false ]]; then
        echo "- Your symptoms did not match any specific rule."
        echo "  General Recommendation:"
        echo "   • Take adequate rest."
        echo "   • Drink plenty of water."
        echo "   • Eat light, healthy food."
        echo "   • Consult a doctor or pharmacist before taking any medicine."
        echo
    fi

    echo "IMPORTANT:"
    echo " • Medication names given are only examples."
    echo " • Always follow the dosage on the package or as prescribed by a doctor."
    echo " • This script is for learning/demo and not for real medical diagnosis."
}

# Main
display_header
get_symptoms
evaluate_rules
exit 0

