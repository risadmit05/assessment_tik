import 'package:hive/hive.dart';
import 'repository_model.dart';

class RepositoryModelAdapter extends TypeAdapter<RepositoryModel> {
  @override
  final int typeId = 0;

  @override
  RepositoryModel read(BinaryReader reader) {
    return RepositoryModel(
      name: reader.readString(),
      fullName: reader.readString(),
      description: reader.readString(),
      stargazersCount: reader.readInt(),
      forksCount: reader.readInt(),
      htmlUrl: reader.readString(),
      ownerName: reader.readString(),
      ownerAvatarUrl: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, RepositoryModel obj) {
    writer.writeString(obj.name);
    writer.writeString(obj.fullName);
    writer.writeString(obj.description);
    writer.writeInt(obj.stargazersCount);
    writer.writeInt(obj.forksCount);
    writer.writeString(obj.htmlUrl);
    writer.writeString(obj.ownerName);
    writer.writeString(obj.ownerAvatarUrl);
  }
}
