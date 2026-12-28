const http=require('node:http')
const os=require('node:os')
const fs=require('node:fs')
const path=require('node:path')
const files={'/index.html':'text/html','/app.js':'text/javascript','/content.js':'text/javascript','/style.css':'text/css','/bunny.svg':'image/svg+xml'}
const lan=process.argv.includes('--lan')
const host=lan?Object.entries(os.networkInterfaces()).filter(([name])=>!/^vEthernet|VirtualBox|VMware/i.test(name)).flatMap(([,list])=>list).find(ip=>ip.family==='IPv4'&&!ip.internal&&/^(192\.168\.|10\.|172\.(1[6-9]|2\d|3[01])\.)/.test(ip.address))?.address:'127.0.0.1'
if(!host)throw Error('Wi-Fi 연결을 확인해 주세요.')
http.createServer((req,res)=>{
 const url=req.url==='/'?'/index.html':req.url
 if(!Object.hasOwn(files,url)||req.method!=='GET')return res.writeHead(404).end()
 res.writeHead(200,{'Content-Type':files[url]+'; charset=utf-8','Cache-Control':'no-store'})
 res.end(fs.readFileSync(path.join(__dirname,url)))
}).listen(4173,host,()=>console.log('돌봄 시그널  http://'+host+':4173/   (종료 Ctrl+C)'))
