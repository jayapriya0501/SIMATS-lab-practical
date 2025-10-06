% Diet system based on disease
disease(diabetes).
disease(hypertension).
disease(obesity).
disease(heart_disease).

% Diet recommendations
diet_for(diabetes, [avoid_sugar, low_carb, high_fiber]).
diet_for(hypertension, [low_sodium, avoid_processed_food, fruits]).
diet_for(obesity, [calorie_restriction, exercise, vegetables]).
diet_for(heart_disease, [low_fat, omega3, whole_grains]).

% Food categories
food_type(sugar, avoid_sugar).
food_type(bread, low_carb).
food_type(vegetables, high_fiber).
food_type(salt, low_sodium).
food_type(fish, omega3).

% Suggest diet
suggest_diet(Disease, Recommendations) :-
    diet_for(Disease, Recommendations).

% Check if food is allowed
food_allowed(Disease, Food) :-
    diet_for(Disease, DietList),
    food_type(Food, Category),
    \+ member(Category, DietList).

% Test diet system
test_diet :-
    write('Diet recommendations:'), nl,
    suggest_diet(Disease, Diet),
    write(Disease), write(': '), write(Diet), nl,
    fail.
test_diet.

:- test_diet.