const fs=require('fs'),f='android/app/src/main/AndroidManifest.xml';let s=fs.readFileSync(f,'utf8');
if(!s.includes('screenOrientation')){s=s.replace('<activity','<activity\n            android:screenOrientation="portrait"');fs.writeFileSync(f,s);console.log('Orientación vertical aplicada')}
