const fs=require('fs'), assert=require('assert')
const html=fs.readFileSync('index.html','utf8')
const context=new Proxy({},{get:()=>()=>{}})
global.document={getElementById:()=>({clientWidth:390,clientHeight:480,getContext:()=>context,replaceChildren(){},add(o){this.length=1;this.value=o.value}})}
global.Option=class{constructor(n,v){this.value=v}}
global.ResizeObserver=class{observe(){}}
global.requestAnimationFrame=()=>{}
global.devicePixelRatio=2
eval(html.split('<script>')[1].split('</script>')[0]+`
;(async()=>{
file.files=[new Blob([fs.readFileSync(process.argv[2])])]
await file.onchange()
console.log(info.textContent,best.textContent,a.length,clock.textContent,dx,dy)
assert(run && a.length>1)
play.onclick();view.onclick();seek.value=42;seek.oninput()
assert(!run && follow && t===42)
console.log(clock.textContent)
file.files=[new Blob(['bad'])];await file.onchange();assert(!a.length)
})()`)
