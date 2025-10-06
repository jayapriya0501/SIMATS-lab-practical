% Medical diagnosis system
symptom(fever).
symptom(cough).
symptom(headache).
symptom(nausea).
symptom(rash).

% Disease rules
disease(flu) :- symptom(fever), symptom(cough), symptom(headache).
disease(cold) :- symptom(cough), symptom(headache).
disease(food_poisoning) :- symptom(nausea), symptom(fever).
disease(allergy) :- symptom(rash), symptom(cough).
disease(migraine) :- symptom(headache), symptom(nausea).

% Patient symptoms
patient_has(john, fever).
patient_has(john, cough).
patient_has(john, headache).
patient_has(mary, nausea).
patient_has(mary, fever).

% Diagnosis predicate
diagnose(Patient, Disease) :-
    disease(Disease),
    forall(symptom_required_for(Disease, Symptom), patient_has(Patient, Symptom)).

symptom_required_for(Disease, Symptom) :-
    clause(disease(Disease), Body),
    member(symptom(Symptom), Body).

% Test diagnosis
test_diagnosis :-
    diagnose(john, Disease1),
    write('John has: '), write(Disease1), nl,
    diagnose(mary, Disease2),
    write('Mary has: '), write(Disease2), nl.

% Run test
:- test_diagnosis.