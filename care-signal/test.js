const http=require('node:http'),fs=require('node:fs')
http.createServer((req,res)=>{
 const name=req.url==='/'?'index.html':req.url.slice(1)
 if(!['index.html','test.html','style.css','app.js','content.js','bunny.svg'].includes(name))return res.writeHead(404).end()
 res.setHeader('Content-Type',({'svg':'image/svg+xml','js':'text/javascript','css':'text/css','html':'text/html'})[name.split('.')[1]]+'; charset=utf-8')
 res.end(fs.readFileSync(name))
}).listen(4174,'127.0.0.1')
