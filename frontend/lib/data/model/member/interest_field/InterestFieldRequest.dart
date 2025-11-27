class InterestFieldRequest {
  InterestFieldRequest({
    required this.data,
  });

  List<String> data;

  InterestFieldRequest.fromJson(Map<String, dynamic> json)
      : data = json['data'];

  Map<String, dynamic> toJson() => {'data': data};
}
