import 'package:flutter_test/flutter_test.dart';
import 'package:vyse_tv/data/profiles/profiles.dart';

void main() {
  test('Profile preserves optional custom avatar across JSON round-trip', () {
    const p = Profile(
      id: 'p1',
      name: 'Main',
      color: 2,
      avatar: 'assets/avatars/crescent_moon.jpg',
    );
    final decoded = Profile.fromJson(p.toJson());
    expect(decoded, isNotNull);
    expect(decoded!.id, 'p1');
    expect(decoded.name, 'Main');
    expect(decoded.color, 2);
    expect(decoded.avatar, 'assets/avatars/crescent_moon.jpg');

    final cleared = decoded.copyWith(clearAvatar: true);
    expect(cleared.avatar, isNull);
    expect(Profile.fromJson(cleared.toJson())!.avatar, isNull);
  });

  test('Profiles.avatars contains all 6 custom uploaded icons plus app icon', () {
    expect(Profiles.avatars.length, 7);
    expect(Profiles.avatars, contains('assets/avatars/pixel_phone.jpg'));
    expect(Profiles.avatars, contains('assets/avatars/spider_lily.jpg'));
    expect(Profiles.avatars, contains('assets/avatars/winged_cat.jpg'));
    expect(Profiles.avatars, contains('assets/avatars/white_lily.jpg'));
    expect(Profiles.avatars, contains('assets/avatars/crescent_moon.jpg'));
    expect(Profiles.avatars, contains('assets/avatars/white_doves.jpg'));
    expect(Profiles.avatars, contains('assets/brand/custom_icon.png'));
  });
}
