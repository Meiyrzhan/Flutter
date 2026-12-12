from pathlib import Path
from getpass import getpass
import os
import subprocess

root = Path(__file__).resolve().parents[1]
key = Path.home() / 'upload-keystore.jks'
props = root / 'android/key.properties'
if props.exists():
    raise SystemExit('android/key.properties already exists; not overwriting it.')
subprocess.run(['git', 'check-ignore', '-q', 'android/key.properties'], cwd=root, check=True)
if not key.exists():
    subprocess.run(['keytool', '-genkeypair', '-v', '-storetype', 'PKCS12',
                    '-keystore', str(key), '-keyalg', 'RSA', '-keysize', '2048',
                    '-validity', '10000', '-alias', 'upload'], check=True)
key.chmod(0o600)
print('Enter the existing keystore password (not your Linux password).')
password = getpass('Keystore password: ')
if not password:
    raise SystemExit('Password cannot be empty.')
# Validate without exposing the password in the process command line.
env = dict(os.environ, USERS_KEY_PASSWORD=password)
subprocess.run(['keytool', '-list', '-keystore', str(key), '-alias', 'upload',
                '-storepass:env', 'USERS_KEY_PASSWORD'], env=env, check=True,
               stdout=subprocess.DEVNULL)

def escape(value):
    return ''.join('\\u%04x' % ord(c) if ord(c) <= 32 or 127 <= ord(c) <= 65535
                   else '\\\\' if c == '\\' else c for c in value)

fd = os.open(props, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
with os.fdopen(fd, 'w') as f:
    f.write(f'storePassword={escape(password)}\nkeyPassword={escape(password)}\nkeyAlias=upload\nstoreFile={escape(str(key))}\n')
print('Signing configured. Back up the keystore outside this laptop; never commit the key or properties.')
