from pathlib import Path
import plistlib
import re

manifest = Path('android/app/src/main/AndroidManifest.xml')
if manifest.exists():
    text = manifest.read_text()
    permissions = ['android.permission.INTERNET', 'android.permission.CAMERA']
    for permission in permissions:
        if f'android:name="{permission}"' not in text:
            text = re.sub(r'(<manifest\b[^>]*>)', rf'\1\n    <uses-permission android:name="{permission}" />', text, count=1)
    queries = ''
    for scheme in ('mailto', 'tel', 'https'):
        if f'android:scheme="{scheme}"' not in text:
            queries += f'\n        <intent>\n            <action android:name="android.intent.action.VIEW" />\n            <data android:scheme="{scheme}" />\n        </intent>'
    if queries:
        if '<queries>' in text:
            text = text.replace('<queries>', '<queries>' + queries, 1)
        else:
            text = text.replace('</manifest>', f'    <queries>{queries}\n    </queries>\n</manifest>')
    if 'android:allowBackup=' not in text:
        text = text.replace('<application', '<application android:allowBackup="false"', 1)
    manifest.write_text(text)
    for gradle in [Path('android/app/build.gradle.kts'), Path('android/app/build.gradle')]:
        if gradle.exists():
            text = gradle.read_text()
            text = text.replace('minSdk = flutter.minSdkVersion', 'minSdk = maxOf(24, flutter.minSdkVersion)').replace('minSdkVersion flutter.minSdkVersion', 'minSdkVersion Math.max(24, flutter.minSdkVersion)')
            gradle.write_text(text)
    print('Android declarations updated.')

info = Path('ios/Runner/Info.plist')
if info.exists():
    data = plistlib.loads(info.read_bytes())
    data['NSCameraUsageDescription'] = 'Take a photo for your profile.'
    data['NSPhotoLibraryUsageDescription'] = 'Choose an image for your profile.'
    info.write_bytes(plistlib.dumps(data, sort_keys=False))
    print('iOS usage descriptions updated.')
    podfile = Path('ios/Podfile')
    if podfile.exists():
        text = podfile.read_text()
        marker = 'flutter_additional_ios_build_settings(target)'
        if marker in text and 'PERMISSION_CAMERA=1' not in text:
            text = text.replace(marker, marker + "\n    target.build_configurations.each do |config|\n      config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= ['$(inherited)', 'PERMISSION_CAMERA=1']\n      unless config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'].include?('PERMISSION_CAMERA=1')\n        config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] << 'PERMISSION_CAMERA=1'\n      end\n    end")
            podfile.write_text(text)
