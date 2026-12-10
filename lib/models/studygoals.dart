//Model for study goals data.

class StudyGoals {
  //creates class studygoal
  final String title;
  final String date;
  final String description;
  final String percentage;
  final String? id;

  StudyGoals({
    required this.title,
    required this.date,
    required this.description,
    required this.percentage,
    this.id,
    //creates required items for study goals
  });
  //Factory for converting study goals data from JSON into app study goals data.
  factory StudyGoals.fromJson(Map<String, dynamic> json) {
    return StudyGoals(
      title: json['Title'] as String,
      date: json['Date'] as String,
      description: json['Description'] as String,
      percentage: json["Percentage"] as String,
      id: json['id'] as String?,
    );
  }

  //Converting in-app study goals to JSON format.
  Map<String, dynamic> toJson() => {
    'Title': title,
    'Date': date,
    'Description': description,
    'Percentage': percentage,
    'id': id,
  };
}

