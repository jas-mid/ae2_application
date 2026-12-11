//Model for study goals data.

class Studygoals {
  //Creates the Studygoals class.
  final String title;
  final String date;
  final String description;
  final String percentage;
  final String? id;

  Studygoals({
    required this.title,
    required this.date,
    required this.description,
    required this.percentage,
    this.id,
    //Creates required items for study goals.
  });
  //Factory for converting study goals data from JSON into app study goals data.
  factory Studygoals.fromJson(Map<String, dynamic> json) {
    return Studygoals(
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

