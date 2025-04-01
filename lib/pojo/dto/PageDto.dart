import 'package:freezed_annotation/freezed_annotation.dart';

part 'PageDto.g.dart';

///PageDTO
@JsonSerializable()
class PageDto {

  ///荷载
  @JsonKey(name: "list")
  List<dynamic>? list;

  ///总页数
  @JsonKey(name: "pages")
  int? pages;

  ///总数据条数
  @JsonKey(name: "total")
  int? total;

  PageDto({
    this.list,
    this.pages,
    this.total,
  });

  factory PageDto.fromJson(Map<String, dynamic> json) => _$PageDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PageDtoToJson(this);
}