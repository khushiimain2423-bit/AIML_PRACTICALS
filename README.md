# AIML Practicals – GitHub Code

This folder contains one source-code file for each of the 30 practical experiments in
`AIML_Practicals_Tutorials_UnitWise.xlsx`.

## File extensions
- `.pl`: Prolog programs (run with SWI-Prolog; open a file and enter its sample query).
- `.py`: Python programs (run with Python 3).

## Running
- Python: `python Exp19_burglary_alarm_bayesian_network.py`
- Prolog: `swipl -s Exp01_knowledge_base.pl` and then enter a query shown in the comments.
- Exp 26 and Exp 28 use NumPy / Matplotlib respectively. Install if needed:
  `pip install numpy matplotlib`

## Important notes about the supplied Excel
The workbook has some differences between the **Task / Title** and **Experiment Description** columns.
The code follows the detailed **Experiment Description** column:
- Exp 10: description asks for a fault-diagnosis expert system (the title mentions Blocks World).
- Exp 11: description asks for Tic-Tac-Toe (the title mentions Water Jug).
- Exp 12: description asks for Water Jug (the title mentions a game-playing agent).
- Exp 13: description asks for Blocks World (the title mentions disease diagnosis).
- Exp 15: description is a theory task about Resolution and Unification; the `.pl` file demonstrates a small Prolog proof/unification example.
- Exp 16: description asks for a Semantic Network and Forward Chaining; the `.pl` file demonstrates semantic-network facts and derived rules.
- Exp 17: description asks for a Legal Eligibility Checker; the `.pl` file uses simplified illustrative eligibility rules.
- Exp 18: description asks for Bayes' Theorem; the `.py` file calculates a posterior probability.

Some probability thresholds and sample data are illustrative because the workbook does not provide a dataset or numerical values for those experiments. Replace them with values supplied by your instructor if required.

**Safety / scope:** Exp 29 is an educational rule-based demonstration, not a medical diagnostic tool. Exp 17 contains simplified eligibility examples and is not legal advice.

## Practical files
- `Exp01_knowledge_base.pl`
- `Exp02_arithmetic_factorial_fibonacci.pl`
- `Exp03_list_operations.pl`
- `Exp04_college_timetable.pl`
- `Exp05_student_performance.pl`
- `Exp06_travel_routes.pl`
- `Exp07_bfs_shortest_path.pl`
- `Exp08_dfs_graph.pl`
- `Exp09_hill_climbing.pl`
- `Exp10_fault_diagnosis.pl`
- `Exp11_tictactoe.pl`
- `Exp12_water_jug.pl`
- `Exp13_blocks_world.pl`
- `Exp14_course_advisor.pl`
- `Exp15_resolution_unification.pl`
- `Exp16_forward_chaining.pl`
- `Exp17_legal_eligibility.pl`
- `Exp18_bayes_theorem.py`
- `Exp19_burglary_alarm_bayesian_network.py`
- `Exp20_uncertain_reasoning.py`
- `Exp21_naive_bayes.py`
- `Exp22_weather_prediction.py`
- `Exp23_student_exam_bayes.py`
- `Exp24_data_labeling_iris.py`
- `Exp25_loan_approval_classifier.py`
- `Exp26_bias_variance_demo.py`
- `Exp27_minmax_scaling.py`
- `Exp28_data_visualization.py`
- `Exp29_viral_infection_reasoning.py`
- `Exp30_classifier_metrics.py`
