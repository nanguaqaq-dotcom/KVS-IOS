import fs from 'node:fs'
import {stripTypeScriptTypes} from 'node:module'
import {createHash} from 'node:crypto'
const ts=fs.readFileSync('ksv-codec.ts','utf8')
if(createHash('sha256').update(ts).digest('hex')!=='445df014667184accc48f1a31b6bd814ddf54e290b8320a53a2ea7eb7a17f352')throw Error('codec mismatch')
const js=stripTypeScriptTypes(ts,{mode:'transform'}).replace(/^export /gm,'')
fs.writeFileSync('index.html',fs.readFileSync('viewer.html','utf8').replace('/*CODEC*/',()=>js))
