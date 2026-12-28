const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const build='build/web',out='build/care-signal-pwa';
const files=['main.dart.js','canvaskit/canvaskit.js','canvaskit/canvaskit.wasm','version.json'];
for(const f of fs.readdirSync(build+'/assets',{recursive:true})){
 if(fs.statSync(path.join(build,'assets',f)).isFile())files.push('assets/'+f.replaceAll('\\','/'));
}
const hash=crypto.createHash('sha256');
function write(name,data){
 const dest=path.join(out,name);
 fs.mkdirSync(path.dirname(dest),{recursive:true});
 fs.writeFileSync(dest,data);hash.update(name).update(data);
}
for(const f of files)write(f,fs.readFileSync(build+'/'+f));
for(const f of ['index.html','manifest.json','favicon.png','icons/Icon-180.png','icons/Icon-192.png','icons/Icon-512.png']){
 write(f,fs.readFileSync('web/'+f));files.push(f);
}
const boot=fs.readFileSync(build+'/flutter_bootstrap.js','utf8');
const loader=boot.lastIndexOf('_flutter.loader.load(');
if(loader<0)throw Error('Missing Flutter loader');
write('flutter_bootstrap.js',boot.slice(0,loader)+fs.readFileSync('web/flutter_bootstrap.js','utf8').split('\n').slice(2).join('\n'));
files.push('flutter_bootstrap.js');
const sw=fs.readFileSync('tool/worker.js','utf8');
const version=hash.update(sw).digest('hex').slice(0,16);
fs.writeFileSync(out+'/sw.js','const cacheName="care-signal-'+version+'", files='+JSON.stringify(files.map(f=>'/'+f))+';\n'+sw);
console.log(version,files.length);
