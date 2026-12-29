// Запуск: node check.cjs. Проверяются экспортированные потоки без сети.
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict')
const dir=path.join(__dirname,'flows')
const files=fs.readdirSync(dir).filter(x=>x.endsWith('.json')).sort()
assert.equal(files.length,12)
const flows=files.map(file=>JSON.parse(fs.readFileSync(path.join(dir,file),'utf8')))
const ids=new Set()
for(const nodes of flows){
 for(const node of nodes){
  assert(!ids.has(node.id));ids.add(node.id)
  for(const id of [...(node.wires||[]).flat(),node.z,node.type==="mqtt-broker"?null:node.broker,node.tab,node.group,node.bot].filter(Boolean)){
   assert(nodes.some(x=>x.id===id),id)
  }
  if(node.func)new Function('msg','flow',node.func)
 }
}
function run(index,payload,flow,position=0,query={}){
 const node=flows[index-1].filter(n=>n.func)[position]
 return new Function('msg','flow',node.func)({payload,req:{query}},flow)
}
assert.equal(run(2,[12,-3,15]).payload,27)
assert.equal(run(3,[5,-1,4]).payload,9)
for(const [id,status] of [['2',200],['9',404],['abc',400],['0',400],[undefined,400],[['1','2'],400]]){
 const result=run(8,null,null,2,{id})
 assert.equal(result.statusCode||200,status)
}
for(const command of ['/start','/info','Проверка']){
 const {payload}=run(10,{content:command,type:'message',chatId:241})
 assert.equal(payload.chatId,241)
 assert.equal(payload.content,command==='/start'?'Привет! Введи /info или отправь текст.':command==='/info'?'Рогунович Анастасия Дмитриевна, группа 241':command)
}
const context=new Map()
for(let i=1;i<=3;i++)assert.equal(run(12,null,context).payload,i)
for(let i=0;i<100;i++){const value=run(9).payload;assert(value>=18&&value<=28)}
console.log('Проверено 12 потоков. Связи и тесты функций в порядке.')

