class InquiryRequest {
  InquiryRequest({required this.content});

  String content;

  InquiryRequest.formJson(Map<String, dynamic> json)
      : content = json['content'];

  Map<String, dynamic> toJson() => {
        'content': content,
      };
}
