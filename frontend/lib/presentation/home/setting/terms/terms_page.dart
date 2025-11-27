import 'package:alumni_developer/presentation/home/setting/setting_components.dart';
import 'package:flutter/cupertino.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return buildBasicSettingScreen(
      title: '서비스이용약관 및 개인정보처리방침',
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.fromLTRB(12, 36, 12, 12),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '서비스이용약관',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '''
제1조(목적)
동문개발자 서비스 이용약관은 아토(이하 "회사"라 합니다)가 제공하는 동문개발자 서비스의 이용과 관련하여 회사와 이용자 간의 권리, 의무 및 책임 사항 등을 규정함을 목적으로 합니다.

제2조(정의)
1. 이 약관에서 사용하는 용어의 정의는 다음과 같습니다.
"서비스"란 회사가 제공하는 모든 서비스 및 기능을 말합니다.
"이용자"란 이 약관에 따라 서비스를 이용하는 회원 및 비회원을 말합니다.
"회원"이란, 서비스에 회원등록을 하고 서비스를 이용하는 자를 말합니다.

제3조(약관 등의 명시와 설명 및 개정)
1. 회사는 이 약관을 서비스 초기화면, 회원가입 화면 및 "내 정보" 메뉴 등에 게시하거나 기타의 방법으로 회원에게 공지 합니다.
2. 회사는 필요하다고 인정되는 경우, 관련법을 위배하지 않는 범위에서 이 약관을 개정할 수 있습니다.
3. 회사는 약관을 개정할 경우, 적용일자 및 개정사유를 명시하여 현행약관과 함께 개정약관 적용일자 7일 전부터 "공 지사항을 통해 공지합니다. 다만, 개정 내용이 회원의 권리 및 의무에 중대한 영향을 미치는 경우에는 적용 일자 30일 전부터 회원의 연락처 또는 서비스 내부 알림 수단으로 개별 공지합니다.
4. 회원은 개정 약관에 동의하지 않을 경우, 제7조(서비스 이용계약의 종료)에 따른 회원 탈퇴 방법으로 거부의사를 표시 할 수 있습니다. 단, 회사가 약관 개정 시 "개정 약관의 적용 일자까지 회원이 거부 의사를 표시하지 아니할 경우 약관 의 개정에 동의한 것으로 간주한다"는 내용을 고지하였음에도 불구하고 회원이 약관 개정에 대한 거부 의사를 표시하 지 아니하면, 회사는 적용 일자부로 개정 약관에 동의한 것으로 간주합니다.
5. 회원은 약관 일부분만을 동의 또는 거부할 수 없습니다.
6. 회사는 제1항부터 제4항까지를 준수하였음에도 불구하고 회원이 약관 개정 사실을 알지 못함으로써 발생한 피해에 대 해 회사의 고의 또는 중대한 과실이 없는 한 어떠한 책임도 지지 않습니다.

제4조(서비스의 제공)
1. 회사는 다음 서비스를 제공합니다.
대학교별 폐쇄형 커뮤니티 서비스
대학, 문화, 활동, 취업 정보 제공 서비스''',
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
