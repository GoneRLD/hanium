enum BoardType {
  free(1, '자유', '자유 게시판'),
  ourUniv(2, '우리 대학', '우리 대학교 게시판'),
  techQNA(3, '기술 Q&A', '기술 Q&A'),
  contest(4, '공모전', '공모전 게시판'),
  job(5, '취업 & 진로', '취업 & 진로 게시판');

  const BoardType(this.id, this.name, this.title);
  final int id;
  final String name;
  final String title;
}