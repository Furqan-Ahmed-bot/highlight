// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class JobModel {
  final String id;
  final String name;
  final String timeStamp;
  final String image;
  final String imageCaption;
  final String description;
  final String status;
  final String date;
  final String time;
  final String zoomMeetingLink;
  final List<String> tags;
  final List<String> requirements;

  JobModel({
    required this.id,
    required this.name,
    required this.timeStamp,
    required this.image,
    required this.imageCaption,
    required this.description,
    required this.status,
    required this.date,
    required this.time,
    required this.zoomMeetingLink,
    required this.tags,
    required this.requirements,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'timeStamp': timeStamp,
      'image': image,
      'imageCaption': imageCaption,
      'description': description,
      'status': status,
      'date': date,
      'time': time,
      'zoom_meeting_link': zoomMeetingLink,
      'tags': tags,
      'requirements': requirements,
    };
  }

  factory JobModel.fromMap(Map<String, dynamic> map) {
    return JobModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      timeStamp: map['timeStamp'] as String? ?? '',
      image: map['image'] as String? ?? '',
      imageCaption: map['imageCaption'] as String? ?? '',
      description: map['description'] as String? ?? '',
      status: map['status'] as String? ?? '',
      date: map['date'] as String? ?? '',
      time: map['time'] as String? ?? '',
      zoomMeetingLink: map['zoom_meeting_link'] as String? ?? '',
      tags: List<String>.from((map['tags'] as List<String>? ?? [] )),
      requirements: List<String>.from((map['requirements'] as List<String>? ?? [])),
    )
    ;
  }

  String toJson() => json.encode(toMap());

  factory JobModel.fromJson(String source) => JobModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
