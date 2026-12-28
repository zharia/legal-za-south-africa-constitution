(()=>{"use strict";
const root=document.querySelector("[data-constitutional-atlas]");if(!root)return;
const $=id=>document.getElementById(id);
const chartEl=$("atlas-chart"),chartPanel=$("atlas-chart-panel"),readerView=$("atlas-reader-view"),readerText=$("atlas-reader-text");
const structureBrowser=document.createElement("section");structureBrowser.id="atlas-structure-browser";structureBrowser.className="atlas-structure-browser";structureBrowser.hidden=true;chartPanel.insertBefore(structureBrowser,chartEl);
const titleEl=$("atlas-selection-title"),metaEl=$("atlas-selection-meta"),textEl=$("atlas-selection-text"),relationsEl=$("atlas-relationships");
const search=$("atlas-search"),chapterFilter=$("atlas-chapter-filter"),results=$("atlas-search-results"),status=$("atlas-status"),semantic=$("atlas-semantic-list");
const SOURCE_BASE="https://github.com/zharia/legal-za-south-africa-constitution/blob/master/";
const params=new URLSearchParams(location.search);
const state={view:params.get("view")||"atlas",sectionId:null,chapter:null,amendmentId:params.get("amendment")||null,depth:1,showDefinedTerms:true,showAmendmentEffects:true,search:"",chart:null,data:null};
const esc=value=>String(value??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
const normal=value=>String(value??"").normalize("NFD").replace(/[\u0300-\u036f]/g,"").toLowerCase();
const sectionById=()=>new Map(state.data.sections.map(s=>[s.id,s]));
const chapterByNumber=()=>new Map(state.data.chapters.map(c=>[String(c.number),c]));
const reducedMotion=()=>window.matchMedia&&window.matchMedia("(prefers-reduced-motion: reduce)").matches;
function updateUrl(replace){const next=new URL(location.href);next.searchParams.set("view",state.view);if(state.sectionId)next.searchParams.set("section",sectionById().get(state.sectionId)?.number||"");else next.searchParams.delete("section");if(state.chapter)next.searchParams.set("chapter",String(state.chapter));else next.searchParams.delete("chapter");if(state.amendmentId)next.searchParams.set("amendment",state.amendmentId);else next.searchParams.delete("amendment");history[replace?"replaceState":"pushState"]({},"",next);}
function showStatus(message){status.textContent=message;}
function selectSection(id,options={}){const section=sectionById().get(id);if(!section)return;state.sectionId=id;state.chapter=null;state.amendmentId=null;renderInspector();renderSemanticList();if(state.view==="read")renderReader();else if(state.view==="structure")renderStructure();else if(options.draw!==false)draw();if(options.url!==false)updateUrl(options.replace===true);}
function selectChapter(number,options={}){if(!chapterByNumber().has(String(number)))return;state.chapter=Number(number);state.sectionId=null;state.amendmentId=null;chapterFilter.value=String(number);renderInspector();renderSemanticList();if(state.view==="structure")renderStructure();else if(options.draw!==false&&state.view!=="read")draw();if(options.url!==false)updateUrl(options.replace===true);}
function selectAmendment(id,options={}){const item=state.data.amendments.find(a=>a.id===id);if(!item)return;state.amendmentId=id;state.sectionId=null;state.chapter=null;renderInspector();renderSemanticList();if(options.draw!==false)draw();if(options.url!==false)updateUrl(options.replace===true);}
function renderInspector(){
 relationsEl.replaceChildren();textEl.replaceChildren();
 if(state.amendmentId){
  const act=state.data.amendments.find(a=>a.id===state.amendmentId);if(!act)return;
  titleEl.textContent=act.title;metaEl.textContent=act.id+" · Gazette publication "+act.gazetteDate+" · "+act.effectCount+" recorded effects";
  const statusLine=document.createElement("p");statusLine.className="atlas-commencement";statusLine.textContent=act.commencementDate?"Commencement date recorded in the amendment replay: "+act.commencementDate+".":"Commencement remains unresolved from the in-scope source records. No date has been inferred.";
  const link=document.createElement("a");link.href=act.sourceUrl;link.target="_blank";link.rel="noopener noreferrer";link.textContent="Open enacted Amendment Act source ↗";textEl.append(statusLine,link);
  const h=document.createElement("h4");h.textContent="Recorded effects";relationsEl.appendChild(h);
  act.effects.forEach(effect=>{const item=document.createElement("article");item.className="atlas-evidence";const strong=document.createElement("strong");strong.textContent=effect.id+" · "+effect.target+" · "+effect.changeKind;const p=document.createElement("p");p.textContent=effect.operativeEffect;item.append(strong,p);if(effect.targetSectionId){const b=document.createElement("button");b.type="button";b.textContent="Open section "+effect.targetSectionNumber;b.addEventListener("click",()=>{switchView("read");selectSection(effect.targetSectionId);});item.appendChild(b);}relationsEl.appendChild(item);});
  return;
 }
 const section=state.sectionId?sectionById().get(state.sectionId):null;
 if(!section&&state.chapter){
  const chapter=chapterByNumber().get(String(state.chapter));titleEl.textContent=chapter.title;metaEl.textContent="Chapter "+chapter.number+" · "+chapter.sectionCount+" indexed sections";textEl.textContent="Choose a section from the structural view or chapter index.";
  const list=document.createElement("div");list.className="atlas-related-list";chapter.sectionIds.forEach(id=>{const s=sectionById().get(id);if(!s)return;const b=document.createElement("button");b.type="button";b.textContent="§ "+s.number+" — "+s.title;b.addEventListener("click",()=>{switchView("read");selectSection(id);});list.appendChild(b);});relationsEl.appendChild(list);return;
 }
 if(!section){titleEl.textContent="Constitutional Atlas";metaEl.textContent="Select a section, chapter or amendment.";textEl.textContent="The relationship graph distinguishes explicit section references, exact occurrences of section 239 defined terms, and enacted amendment effects. Each relationship type has its own visual encoding and source trail.";return;}
 titleEl.textContent="§ "+section.number+" — "+section.title;metaEl.textContent="Chapter "+section.chapter+" · "+section.chapterTitle.replace(/^Chapter \d+:\s*/,"")+" · Source lines "+section.source.startLine+"–"+section.source.endLine;
 const p=document.createElement("p");p.textContent="Read the complete provision here, in context, without leaving the Constitutional Atlas.";
 const readButton=document.createElement("button");readButton.type="button";readButton.className="atlas-primary-action";readButton.textContent="Read § "+section.number+" in the Atlas";readButton.addEventListener("click",()=>switchView("read"));
 const link=document.createElement("a");link.href=section.source.repositoryUrl;link.target="_blank";link.rel="noopener noreferrer";link.textContent="Inspect pinned source lines on GitHub ↗";link.className="atlas-source-link";textEl.append(p,readButton,link);
 const related=state.data.relationships.filter(r=>(r.kind==="textual_reference"||r.kind==="defined_term_occurrence"||r.kind==="amendment_effect")&&(r.sourceSectionId===section.id||r.targetSectionId===section.id));
 const outgoing=related.filter(r=>r.sourceSectionId===section.id),incoming=related.filter(r=>r.targetSectionId===section.id);
 const heading=document.createElement("h4");heading.textContent="Indexed relationships · "+outgoing.length+" outgoing · "+incoming.length+" incoming";relationsEl.appendChild(heading);
 if(!related.length){const empty=document.createElement("p");empty.className="atlas-muted";empty.textContent="No indexed relationships are recorded for this provision.";relationsEl.appendChild(empty);}
 related.forEach(r=>{
  const item=document.createElement("article");item.className="atlas-evidence";
  if(r.kind==="amendment_effect"){
   const act=state.data.amendments.find(a=>a.id===r.instrumentId);if(!act)return;
   const label=document.createElement("strong");label.textContent="Amendment effect · "+act.title+" · "+r.effectId;
   const quote=document.createElement("p");quote.textContent=r.evidence.operativeEffect;
   const source=document.createElement("a");source.href=r.evidence.sourceUrl;source.target="_blank";source.rel="noopener noreferrer";source.textContent="Enacted Amendment Act source ↗";
   const open=document.createElement("button");open.type="button";open.textContent="Inspect Amendment Act";open.addEventListener("click",()=>{switchView("amendments");selectAmendment(act.id);});
   item.append(label,quote,source,open);relationsEl.appendChild(item);return;
  }
  const other=sectionById().get(r.sourceSectionId===section.id?r.targetSectionId:r.sourceSectionId);if(!other)return;
  const label=document.createElement("strong");
  label.textContent=r.kind==="defined_term_occurrence"?(r.sourceSectionId===section.id?"Defines the term “"+r.definedTerm+"” used in § ":"Uses the defined term “"+r.definedTerm+"” from § ")+other.number+" — "+other.title:(r.sourceSectionId===section.id?"Refers to":"Referenced by")+" § "+other.number+" — "+other.title;
  const quote=document.createElement("p");quote.textContent="“"+r.evidence.text+"”";
  const source=document.createElement("a");source.href=SOURCE_BASE+r.evidence.path+"#L"+r.evidence.line;source.target="_blank";source.rel="noopener noreferrer";source.textContent="Evidence · "+r.evidence.path+":"+r.evidence.line+" ↗";
  item.append(label,quote,source);
  if(r.kind==="defined_term_occurrence"){const def=document.createElement("a");def.href=SOURCE_BASE+r.definitionEvidence.path+"#L"+r.definitionEvidence.line;def.target="_blank";def.rel="noopener noreferrer";def.textContent="Definition · "+r.definitionEvidence.path+":"+r.definitionEvidence.line+" ↗";item.appendChild(def);}
  const open=document.createElement("button");open.type="button";open.textContent="Open related section";open.addEventListener("click",()=>{switchView("read");selectSection(other.id);});item.appendChild(open);relationsEl.appendChild(item);
 });
}
function renderStructure(){
 if(!state.data)return;
 structureBrowser.replaceChildren();
 const selected=state.sectionId?sectionById().get(state.sectionId):null;
 const chapterNumber=selected?selected.chapter:(state.chapter||1);
 const chapter=chapterByNumber().get(String(chapterNumber));
 const intro=document.createElement("div");intro.className="atlas-structure-intro";
 const eyebrow=document.createElement("span");eyebrow.className="kicker";eyebrow.textContent="The constitutional hierarchy";
 const heading=document.createElement("h3");heading.textContent="14 chapters · 244 indexed provisions";
 const description=document.createElement("p");description.textContent="Choose a chapter to inspect its provisions. Choose any provision to open its complete text in the reader.";
 intro.append(eyebrow,heading,description);structureBrowser.appendChild(intro);
 const layout=document.createElement("div");layout.className="atlas-structure-layout";
 const nav=document.createElement("nav");nav.className="atlas-chapter-index";nav.setAttribute("aria-label","Constitutional chapters");
 const navHeading=document.createElement("h4");navHeading.textContent="Chapters";nav.appendChild(navHeading);
 state.data.chapters.forEach(c=>{
  const b=document.createElement("button");b.type="button";b.className="atlas-chapter-card";b.setAttribute("aria-pressed",String(c.number===chapterNumber));
  const number=document.createElement("span");number.className="atlas-chapter-number";number.textContent="CHAPTER "+String(c.number).padStart(2,"0");
  const name=document.createElement("strong");name.textContent=c.title;
  const count=document.createElement("small");const sections=c.sectionIds.map(id=>sectionById().get(id)).filter(Boolean);count.textContent=sections.length+" provisions · §§ "+(sections[0]?.number||"—")+"–"+(sections[sections.length-1]?.number||"—");
  b.append(number,name,count);b.addEventListener("click",()=>selectChapter(c.number));nav.appendChild(b);
 });
 const detail=document.createElement("section");detail.className="atlas-chapter-detail";detail.setAttribute("aria-labelledby","atlas-selected-chapter-title");
 const kicker=document.createElement("span");kicker.className="kicker";kicker.textContent="Selected chapter";
 const chapterHeading=document.createElement("h4");chapterHeading.id="atlas-selected-chapter-title";chapterHeading.textContent="Chapter "+chapter.number+" · "+chapter.title;
 const chapterMeta=document.createElement("p");chapterMeta.className="atlas-chapter-meta";chapterMeta.textContent=chapter.sectionCount+" indexed provisions · Select a provision to read its text.";
 const provisions=document.createElement("div");provisions.className="atlas-provision-index";
 chapter.sectionIds.forEach(id=>{const s=sectionById().get(id);if(!s)return;const b=document.createElement("button");b.type="button";b.className="atlas-provision-link";b.dataset.sectionId=s.id;b.setAttribute("aria-current",String(s.id===state.sectionId));const n=document.createElement("strong");n.textContent="§ "+s.number;const t=document.createElement("span");t.textContent=s.title;const action=document.createElement("small");action.textContent="Read provision →";b.append(n,t,action);b.addEventListener("click",()=>{selectSection(s.id);switchView("read");});provisions.appendChild(b);});
 detail.append(kicker,chapterHeading,chapterMeta,provisions);layout.append(nav,detail);structureBrowser.appendChild(layout);
}
function appendProvisionInline(parent,value){
 const parts=String(value).replace(/\{:\.[^}]+\}/g,"").split(/(\*\*[^*]+\*\*|\*[^*]+\*|<br\s*\/?>)/gi);
 parts.forEach(part=>{if(!part)return;if(/^<br\s*\/?>$/i.test(part)){parent.appendChild(document.createElement("br"));return;}if(part.startsWith("**")&&part.endsWith("**")){const strong=document.createElement("strong");strong.textContent=part.slice(2,-2);parent.appendChild(strong);return;}if(part.startsWith("*")&&part.endsWith("*")){const em=document.createElement("em");em.textContent=part.slice(1,-1);parent.appendChild(em);return;}parent.appendChild(document.createTextNode(part));});
}
function renderProvisionText(sourceText){
 const fragment=document.createDocumentFragment(),lines=String(sourceText||"").replace(/\r/g,"").split("\n");
 let paragraph=[],listStack=[],inLiquid=false;
 const flushParagraph=()=>{if(!paragraph.length)return;const p=document.createElement("p");appendProvisionInline(p,paragraph.join(" "));fragment.appendChild(p);paragraph=[];};
 const closeLists=()=>{listStack=[];};
 const parseTableRow=line=>line.trim().replace(/^\|/,"").replace(/\|$/,"").split("|").map(cell=>cell.trim());
 const appendCell=(cell,tag,row)=>{const el=document.createElement(tag);cell.split(/<br\s*\/?>/i).forEach((part,i)=>{if(i)el.appendChild(document.createElement("br"));el.appendChild(document.createTextNode(part.replace(/\*\*/g,"")));});row.appendChild(el);};
 for(let i=0;i<lines.length;i++){
  const raw=lines[i],line=raw.trim();
  if(/^\{%/.test(line)){if(/\{%\s*if\b/.test(line))inLiquid=true;if(/\{%\s*endif\s*%\}/.test(line))inLiquid=false;continue;}
  if(inLiquid||!line||/^\{\{/.test(line)||/^\{:\./.test(line)){if(!line)flushParagraph();continue;}
  if(/^#{1,6}\s+\d+[A-Z]?\.\s+/.test(line)){flushParagraph();closeLists();continue;}
  if(line.startsWith("|")){
   flushParagraph();closeLists();const rows=[];while(i<lines.length&&lines[i].trim().startsWith("|")){rows.push(parseTableRow(lines[i]));i++;}i--;
   const table=document.createElement("table");table.className="atlas-provision-table";if(rows.length){const thead=document.createElement("thead"),tr=document.createElement("tr");rows[0].forEach(cell=>appendCell(cell,"th",tr));thead.appendChild(tr);table.appendChild(thead);const tbody=document.createElement("tbody");rows.slice(1).filter(row=>!row.every(cell=>/^[-:]+$/.test(cell))).forEach(row=>{const tr=document.createElement("tr");row.forEach(cell=>appendCell(cell,"td",tr));tbody.appendChild(tr);});table.appendChild(tbody);}const wrap=document.createElement("div");wrap.className="atlas-provision-table-wrap";wrap.appendChild(table);fragment.appendChild(wrap);continue;
  }
  const quote=line.match(/^>\s?(.*)$/);if(quote){flushParagraph();closeLists();const block=document.createElement("blockquote");appendProvisionInline(block,quote[1]);fragment.appendChild(block);continue;}
  const item=raw.match(/^([ \t]*)(?:\d+)\.\s+(.*)$/);
  if(item){
   flushParagraph();const depth=Math.floor(item[1].replace(/\t/g,"    ").length/4);
   while(listStack.length>depth+1)listStack.pop();
   while(listStack.length<depth+1){let list;if(listStack.length===0){list=document.createElement("ol");fragment.appendChild(list);}else{const parent=listStack[listStack.length-1];if(!parent.lastItem){parent.lastItem=document.createElement("li");parent.list.appendChild(parent.lastItem);}list=document.createElement("ol");parent.lastItem.appendChild(list);}list.type=depth===1?"a":depth===2?"i":"1";listStack.push({list,lastItem:null});}
   const current=listStack[depth],li=document.createElement("li"),content=item[2].replace(/^\{:\.unnumbered\}/,"");if(item[2].startsWith("{:.unnumbered}"))li.className="atlas-unnumbered";appendProvisionInline(li,content);current.list.appendChild(li);current.lastItem=li;continue;
  }
  if(/^#{1,6}\s+/.test(line)){flushParagraph();closeLists();const h=document.createElement("h4");appendProvisionInline(h,line.replace(/^#{1,6}\s+/,""));fragment.appendChild(h);continue;}
  closeLists();paragraph.push(line);
 }
 flushParagraph();return fragment;
}
function renderReader(){
 const section=state.sectionId?sectionById().get(state.sectionId):null;
 if(!section){readerText.textContent="Select a section from the Atlas, Structure or search results to read its complete pinned source text.";return;}
 $("atlas-reader-heading").textContent="§ "+section.number+" — "+section.title;
 readerText.replaceChildren();
 const content=document.createElement("div");content.className="atlas-provision-content";content.appendChild(renderProvisionText(section.text));readerText.appendChild(content);
 const source=document.createElement("p");source.className="atlas-source-meta";source.textContent="Pinned English source: "+section.source.path+", lines "+section.source.startLine+"–"+section.source.endLine+". Historical source snapshot; not represented as a consolidated statement of current law.";
 const link=document.createElement("a");link.href=section.source.repositoryUrl;link.target="_blank";link.rel="noopener noreferrer";link.textContent="Inspect the exact source lines on GitHub ↗";
 const back=document.createElement("button");back.type="button";back.className="atlas-reader-back";back.textContent="Back to constitutional structure";back.addEventListener("click",()=>switchView("structure"));
 readerText.append(source,link,back);
}
function renderSearch(){results.replaceChildren();const q=normal(state.search);if(!q){results.hidden=true;return;}const matches=state.data.sections.filter(s=>normal(s.number+" "+s.title+" "+s.text).includes(q)).slice(0,20);results.hidden=false;const heading=document.createElement("p");heading.className="atlas-search-count";heading.textContent=matches.length+" matching provisions"+(matches.length===20?" (first 20 shown)":"");results.appendChild(heading);matches.forEach(s=>{const b=document.createElement("button");b.type="button";b.className="atlas-search-result";const strong=document.createElement("strong");strong.textContent="§ "+s.number+" · "+s.title;const small=document.createElement("small");small.textContent="Chapter "+s.chapter+" · "+s.chapterTitle.replace(/^Chapter \d+:\s*/,"");b.append(strong,small);b.addEventListener("click",()=>{selectSection(s.id);switchView("read");results.hidden=true;});results.appendChild(b);});if(!matches.length){const p=document.createElement("p");p.textContent="No matching constitutional sections.";results.appendChild(p);}}
function renderSemanticList(){semantic.replaceChildren();const h=document.createElement("h3");h.textContent="Explore without the chart";semantic.appendChild(h);const list=document.createElement("div");list.className="atlas-semantic-grid";const visible=state.chapter?state.data.sections.filter(s=>s.chapter===state.chapter):state.data.sections;visible.forEach(s=>{const b=document.createElement("button");b.type="button";b.textContent="§ "+s.number+" · "+s.title;b.setAttribute("aria-pressed",String(s.id===state.sectionId));b.addEventListener("click",()=>selectSection(s.id));list.appendChild(b);});semantic.appendChild(list);}
function chartBase(){return{backgroundColor:"transparent",animation:!reducedMotion(),animationDuration:reducedMotion()?0:420,textStyle:{fontFamily:"Inter, system-ui, sans-serif",color:"#dce7ef"},tooltip:{backgroundColor:"#071a2b",borderColor:"#426078",textStyle:{color:"#f5f2eb"},confine:true},aria:{enabled:true,decal:{show:true}},grid:{left:55,right:35,top:50,bottom:65,containLabel:true}};}
function graphView(){
 const refs=state.data.relationships.filter(r=>r.kind==="textual_reference"||(state.showDefinedTerms&&r.kind==="defined_term_occurrence"));
 const amendmentEffects=state.showAmendmentEffects?state.data.relationships.filter(r=>r.kind==="amendment_effect"):[];
 let nodes=[],links=[];
 const selected=state.sectionId?sectionById().get(state.sectionId):null;
 function appendAmendmentNodes(sectionIds){
  const relevant=amendmentEffects.filter(r=>sectionIds.has(r.targetSectionId));
  const actIds=new Set(relevant.map(r=>r.instrumentId));
  actIds.forEach(id=>{const act=state.data.amendments.find(a=>a.id===id);if(act)nodes.push({id:"amendment-"+id,name:"Act "+id,amendmentId:id,title:act.title,symbol:"diamond",symbolSize:27,itemStyle:{color:"#edbd61",borderColor:"#fff0c8",borderWidth:1}});});
  const grouped=new Map();
  relevant.forEach(r=>{const key=r.instrumentId+"|"+r.targetSectionId;if(!grouped.has(key))grouped.set(key,{instrumentId:r.instrumentId,targetSectionId:r.targetSectionId,count:0,effectIds:[]});const item=grouped.get(key);item.count++;item.effectIds.push(r.effectId);});
  grouped.forEach(item=>links.push({source:"amendment-"+item.instrumentId,target:item.targetSectionId,value:item.count,kind:"amendment_effect",instrumentId:item.instrumentId,lineStyle:{color:"#edbd61",width:2,opacity:.78,type:"solid",curveness:.1}}));
 }
 function sectionLinks(ids){
  return refs.filter(r=>ids.has(r.sourceSectionId)&&ids.has(r.targetSectionId)).map(r=>({
   source:r.sourceSectionId,target:r.targetSectionId,kind:r.kind,definedTerm:r.definedTerm,evidenceLine:r.evidence.line,
   lineStyle:{width:r.kind==="defined_term_occurrence"?1.5:1,opacity:.7,color:r.kind==="defined_term_occurrence"?"#64c6cf":"#8fb8cf",type:r.kind==="defined_term_occurrence"?"dotted":"solid",curveness:.12}
  }));
 }
 if(selected){
  const distances=new Map([[selected.id,0]]);let frontier=[selected.id];
  for(let depth=1;depth<=state.depth;depth++){const next=[];frontier.forEach(id=>refs.forEach(r=>{let other=null;if(r.sourceSectionId===id)other=r.targetSectionId;else if(r.targetSectionId===id)other=r.sourceSectionId;if(other&&!distances.has(other)){distances.set(other,depth);next.push(other);}}));frontier=next;}
  const ids=new Set(distances.keys());
  nodes=[...ids].map(id=>{const s=sectionById().get(id);return{id,name:"§ "+s.number,sectionId:id,title:s.title,chapter:s.chapter,symbolSize:id===selected.id?34:Math.max(13,23-distances.get(id)*4),itemStyle:{color:id===selected.id?"#f0c46b":(s.chapter===2?"#79c4e7":"#65a4c5"),borderColor:id===selected.id?"#fff1c8":"#b8d9e8",borderWidth:id===selected.id?3:1}};});
  links=sectionLinks(ids);appendAmendmentNodes(ids);
 }else if(state.chapter){
  const ids=new Set(state.data.sections.filter(s=>s.chapter===state.chapter).map(s=>s.id));
  refs.forEach(r=>{if(ids.has(r.sourceSectionId))ids.add(r.targetSectionId);if(ids.has(r.targetSectionId))ids.add(r.sourceSectionId);});
  nodes=[...ids].map(id=>{const s=sectionById().get(id);return{id,name:"§ "+s.number,sectionId:id,title:s.title,chapter:s.chapter,symbolSize:s.chapter===state.chapter?22:15,itemStyle:{color:s.chapter===state.chapter?"#f0c46b":"#6da8c8"}};});
  links=sectionLinks(ids);appendAmendmentNodes(ids);
 }else{
  nodes=state.data.chapters.map(c=>({id:c.id,name:"CH "+c.number,chapterNumber:c.number,title:c.title,symbolSize:30,itemStyle:{color:c.number===2?"#f0c46b":"#5c9fc4"}}));
  links=state.data.aggregates.chapterLinks.map(l=>({source:"chapter-"+l.sourceChapter,target:"chapter-"+l.targetChapter,value:l.value,kind:"textual_reference",lineStyle:{width:Math.min(6,1+Math.log2(l.value+1)),opacity:.55,color:"#8fb8cf",type:"solid",curveness:.18}}));
  if(amendmentEffects.length){
   const grouped=new Map();amendmentEffects.forEach(r=>{const key=r.instrumentId+"|"+r.targetChapter;if(!grouped.has(key))grouped.set(key,{instrumentId:r.instrumentId,targetChapter:r.targetChapter,count:0});grouped.get(key).count++;});
   grouped.forEach(item=>{const act=state.data.amendments.find(a=>a.id===item.instrumentId);if(act&&!nodes.some(n=>n.id==="amendment-"+item.instrumentId))nodes.push({id:"amendment-"+item.instrumentId,name:"Act "+item.instrumentId,amendmentId:item.instrumentId,title:act.title,symbol:"diamond",symbolSize:25,itemStyle:{color:"#edbd61",borderColor:"#fff0c8",borderWidth:1}});links.push({source:"amendment-"+item.instrumentId,target:"chapter-"+item.targetChapter,value:item.count,kind:"amendment_effect",instrumentId:item.instrumentId,lineStyle:{width:Math.min(5,1+Math.log2(item.count+1)),opacity:.78,color:"#edbd61",type:"solid",curveness:.15}});});
  }
 }
 const heading=selected?"Section § "+selected.number+" · relationship neighbourhood":state.chapter?"Chapter "+state.chapter+" · connected provisions":"Constitutional relationship overview";
 return{...chartBase(),title:{text:heading,left:8,top:4,textStyle:{fontSize:15,fontWeight:600,color:"#f3f0e9"}},tooltip:{...chartBase().tooltip,formatter:p=>{if(p.dataType==="node")return esc(p.data.name)+"<br>"+esc(p.data.title||"Chapter "+p.data.chapterNumber);if(p.data.kind==="amendment_effect")return "Amendment effect · Act "+p.data.instrumentId;if(p.data.kind==="defined_term_occurrence")return "Defined term · "+esc(p.data.definedTerm);return "Explicit constitutional cross-reference";}},series:[{type:"graph",layout:"force",roam:true,draggable:true,focusNodeAdjacency:true,data:nodes,links,edgeSymbol:["none","arrow"],edgeSymbolSize:7,label:{show:true,position:"right",color:"#e8f0f5",fontSize:10,formatter:p=>p.dataType==="node"?p.data.name:""},lineStyle:{color:"#8fb8cf",opacity:.55,curveness:.12},emphasis:{focus:"adjacency",lineStyle:{width:3,opacity:1},label:{show:true}},force:{repulsion:selected?260:210,gravity:.08,edgeLength:selected?100:120,layoutAnimation:!reducedMotion()},scaleLimit:{min:.15,max:5}}]};
}
function structureView(){const tree=state.data.chapters.map(c=>({name:"Chapter "+c.number+" · "+c.title,chapterNumber:c.number,value:c.sectionCount,children:c.sectionIds.map(id=>{const s=sectionById().get(id);return{name:"§ "+s.number+" · "+s.title,sectionId:id,value:1,itemStyle:{color:s.chapter===2?"#70b8da":"#548eae"}};})}));return{...chartBase(),title:{text:"The Constitution · hierarchy of chapters and sections",left:8,top:4,textStyle:{color:"#f3f0e9",fontSize:15}},series:[{type:"sunburst",data:tree,radius:["12%","88%"],sort:null,emphasis:{focus:"ancestor"},label:{rotate:"radial",color:"#f4f1e9",fontSize:10},itemStyle:{borderColor:"#071a2b",borderWidth:2},levels:[{},{r0:"12%",r:"42%",label:{rotate:0,fontSize:12,fontWeight:700}},{r0:"42%",r:"88%",label:{rotate:"radial",fontSize:9}}]}]};}
function timelineView(){const acts=state.data.amendments,labels=acts.map(a=>a.id);return{...chartBase(),title:{text:"Enacted constitutional amendments · Gazette chronology",left:8,top:4,textStyle:{color:"#f3f0e9",fontSize:15}},grid:{left:145,right:35,top:55,bottom:45},xAxis:{type:"time",axisLabel:{color:"#b9cbd7"},axisLine:{lineStyle:{color:"#49677c"}},splitLine:{lineStyle:{color:"rgba(150,180,200,.12)"}}},yAxis:{type:"category",data:labels,inverse:true,axisLabel:{color:"#d9e5ec"},axisLine:{lineStyle:{color:"#49677c"}},axisTick:{show:false}},series:[{type:"scatter",data:acts.map(a=>({value:[a.gazetteDate,a.id,a.effectCount],amendmentId:a.id,title:a.title,commencement:a.commencementStatus})),symbolSize:p=>Math.max(12,Math.min(34,10+p[2]*1.8)),itemStyle:{color:"#e7b957",borderColor:"#fff0c8",borderWidth:1},label:{show:true,position:"right",formatter:p=>p.data.value[2]+" effects",color:"#e4edf3",fontSize:9},emphasis:{scale:1.3}}]};}
function matrixView(){
 const chapters=state.data.aggregates.chapterMatrix.chapters,values=state.data.aggregates.chapterMatrix.values,data=[];
 for(let y=0;y<14;y++)for(let x=0;x<14;x++)data.push([x,y,values[y][x],chapters[y].number,chapters[x].number]);
 return{...chartBase(),
  title:{text:"Where constitutional cross-references travel",subtext:"Rows are source chapters · columns are referenced chapters · cell labels show exact counts",left:8,top:4,textStyle:{color:"#f3f0e9",fontSize:15},subtextStyle:{color:"#a9bdca",fontSize:10}},
  grid:{left:105,right:24,top:78,bottom:118},
  xAxis:{type:"category",name:"TARGET CHAPTER",nameLocation:"middle",nameGap:76,nameTextStyle:{color:"#a9bdca",fontSize:10,fontWeight:700},data:chapters.map(c=>"Ch "+c.number),axisLabel:{color:"#e3edf3",fontSize:11,fontWeight:600,rotate:45,margin:13},axisLine:{lineStyle:{color:"#66849a",width:1.5}},axisTick:{show:false},splitArea:{show:false}},
  yAxis:{type:"category",name:"SOURCE CHAPTER",nameLocation:"middle",nameGap:78,nameTextStyle:{color:"#a9bdca",fontSize:10,fontWeight:700},data:chapters.map(c=>"Ch "+c.number),axisLabel:{color:"#e3edf3",fontSize:11,fontWeight:600,margin:12},axisLine:{lineStyle:{color:"#66849a",width:1.5}},axisTick:{show:false},splitArea:{show:false}},
  visualMap:{type:"piecewise",dimension:2,orient:"horizontal",left:"center",bottom:8,itemWidth:18,itemHeight:12,itemGap:10,textStyle:{color:"#dce7ef",fontSize:10},pieces:[
   {value:0,label:"0 · None",color:"#172d40"},
   {value:1,label:"1",color:"#28617e"},
   {min:2,max:3,label:"2–3",color:"#368da8"},
   {min:4,max:6,label:"4–6",color:"#66b9b8"},
   {min:7,max:10,label:"7–10",color:"#b2cf78"},
   {min:11,max:15,label:"11–15",color:"#e6c45e"},
   {min:16,label:"16+",color:"#ef8846"}
  ]},
  tooltip:{...chartBase().tooltip,formatter:p=>"Chapter "+p.data[3]+" → Chapter "+p.data[4]+"<br><strong>"+p.data[2]+" explicit references</strong>"},
  series:[{type:"heatmap",data,label:{show:true,fontSize:11,fontWeight:700,formatter:p=>p.data[2]===0?"{muted|·}":(p.data[2]>=7?"{dark|"+p.data[2]+"}":"{light|"+p.data[2]+"}"),rich:{light:{color:"#f5f8fa",fontWeight:700},dark:{color:"#102536",fontWeight:800},muted:{color:"#71899a",fontWeight:600}}},itemStyle:{borderColor:"#071a2b",borderWidth:2,borderRadius:2},emphasis:{label:{show:true,fontSize:13,fontWeight:800},itemStyle:{borderColor:"#fff0c8",borderWidth:2,shadowBlur:12,shadowColor:"rgba(0,0,0,.55)"}}}]
 };
}
function chordView(){
 const totals=new Map();
 state.data.aggregates.chapterLinks.forEach(l=>{totals.set(l.sourceChapter,(totals.get(l.sourceChapter)||0)+l.value);totals.set(l.targetChapter,(totals.get(l.targetChapter)||0)+l.value);});
 const nodes=state.data.chapters.map(c=>({name:"Chapter "+c.number,chapterNumber:c.number,value:totals.get(c.number)||0,title:c.title,itemStyle:{color:c.number===2?"#edbd61":"#64a7c8",borderColor:"#d6e8f1",borderWidth:1},label:{show:true,position:"outside",color:"#f3f0e9",fontSize:11}}));
 const links=state.data.aggregates.chapterLinks.map(l=>({source:"Chapter "+l.sourceChapter,target:"Chapter "+l.targetChapter,value:l.value,sourceChapter:l.sourceChapter,targetChapter:l.targetChapter}));
 return{...chartBase(),title:{text:"Directed chapter-to-chapter constitutional relationships",left:8,top:4,textStyle:{color:"#f3f0e9",fontSize:15}},tooltip:{...chartBase().tooltip,formatter:p=>p.dataType==="edge"?p.data.source+" → "+p.data.target+"<br>"+p.data.value+" explicit references":p.data.name+"<br>"+p.data.value+" incoming and outgoing references"},series:[{type:"chord",data:nodes,links,radius:["58%","78%"],startAngle:90,clockwise:true,padAngle:1,minAngle:1.5,lineStyle:{color:"gradient",opacity:.5},emphasis:{focus:"adjacency",lineStyle:{opacity:1}},label:{show:true,position:"outside",color:"#f3f0e9",fontSize:11}}]};
}
function inspectChapterPair(from,to){
 const pair=state.data.relationships.filter(r=>r.kind==="textual_reference"&&r.sourceChapter===Number(from)&&r.targetChapter===Number(to));
 state.sectionId=null;state.chapter=Number(from);state.amendmentId=null;chapterFilter.value=String(from);
 titleEl.textContent="Chapter "+from+" → Chapter "+to;metaEl.textContent=pair.length+" explicit textual-reference records · source chapter "+from+" · target chapter "+to;
 textEl.textContent="This cell aggregates only explicit references found in constitutional provision text. Select a record to inspect the exact source provision and line.";
 relationsEl.replaceChildren();
 pair.forEach(r=>{const source=sectionById().get(r.sourceSectionId),target=sectionById().get(r.targetSectionId);const item=document.createElement("article");item.className="atlas-evidence";const strong=document.createElement("strong");strong.textContent="§ "+source.number+" "+source.title+" → § "+target.number+" "+target.title;const quote=document.createElement("p");quote.textContent="“"+r.evidence.text+"”";const evidence=document.createElement("a");evidence.href=SOURCE_BASE+r.evidence.path+"#L"+r.evidence.line;evidence.target="_blank";evidence.rel="noopener noreferrer";evidence.textContent="Evidence · "+r.evidence.path+":"+r.evidence.line+" ↗";const open=document.createElement("button");open.type="button";open.textContent="Read source section";open.addEventListener("click",()=>{switchView("read");selectSection(source.id);});item.append(strong,quote,evidence,open);relationsEl.appendChild(item);});
 if(!pair.length){const empty=document.createElement("p");empty.className="atlas-muted";empty.textContent="No explicit section references are recorded for this chapter pair.";relationsEl.appendChild(empty);}
 renderSemanticList();updateUrl();
}
function draw(){if(state.view==="structure"){renderStructure();return;}if(!state.chart)return;chartEl.hidden=false;let option;if(state.view==="amendments")option=timelineView();else if(state.view==="matrix")option=matrixView();else if(state.view==="chord")option=chordView();else option=graphView();state.chart.setOption(option,true);state.chart.off("click");state.chart.on("click",p=>{if(p.seriesType==="sunburst"){if(p.data.sectionId)selectSection(p.data.sectionId);else if(p.data.chapterNumber)selectChapter(p.data.chapterNumber);return;}if(p.seriesType==="scatter"&&p.data.amendmentId){selectAmendment(p.data.amendmentId);return;}if(p.seriesType==="heatmap"){const from=Number(p.data[3]),to=Number(p.data[4]);inspectChapterPair(from,to);showStatus("Chapter "+from+" → Chapter "+to+": "+p.data[2]+" explicit references. Matrix counts textual references only.");return;}if(p.seriesType==="graph"&&p.dataType==="node"){if(p.data.sectionId)selectSection(p.data.sectionId);else if(p.data.amendmentId){switchView("amendments");selectAmendment(p.data.amendmentId);}else if(p.data.chapterNumber)selectChapter(p.data.chapterNumber);return;}if(p.seriesType==="graph"&&p.dataType==="edge"){if(p.data.kind==="amendment_effect"){switchView("amendments");selectAmendment(p.data.instrumentId);}else if(p.data.source&&String(p.data.source).startsWith("section-"))selectSection(p.data.source);return;}if(p.seriesType==="chord"&&p.dataType==="edge"){inspectChapterPair(Number(p.data.sourceChapter),Number(p.data.targetChapter));showStatus("Directed cross-chapter textual references: "+p.data.value+". The inspector lists the source evidence.");}if(p.seriesType==="chord"&&p.dataType==="node")selectChapter(p.data.chapterNumber);});renderSemanticList();}
function switchView(view,update=true){if(!["atlas","structure","read","amendments","matrix","chord"].includes(view))view="atlas";state.view=view;document.querySelectorAll("[data-atlas-view]").forEach(b=>b.setAttribute("aria-pressed",String(b.dataset.atlasView===view)));const isReader=view==="read",isStructure=view==="structure";chartPanel.hidden=isReader;readerView.hidden=!isReader;chartPanel.classList.toggle("is-structure",isStructure);structureBrowser.hidden=!isStructure;chartEl.hidden=isStructure;semantic.hidden=isStructure;const heading=chartPanel.querySelector(".atlas-chart-heading h3"),description=chartPanel.querySelector(".atlas-chart-heading p");if(isStructure){heading.textContent="Constitutional structure";description.textContent="A chapter-and-provision index, arranged in the order of the Constitution.";renderStructure();}else if(isReader)renderReader();else{heading.textContent="Interactive constitutional visualisation";description.textContent="Select any node, segment, event or matrix cell to inspect its source context.";draw();}if(update)updateUrl();}
function load(){const url=root.dataset.bundleUrl;if(!url){showStatus("Atlas data URL is not configured.");return;}fetch(url,{cache:"no-cache"}).then(response=>{if(!response.ok)throw new Error("Atlas data request failed ("+response.status+")");return response.json();}).then(data=>{if(data.schemaVersion!==1||data.sections?.length!==244||data.chapters?.length!==14)throw new Error("Atlas data schema or canonical inventory check failed.");state.data=data;data.chapters.forEach(ch=>{const o=document.createElement("option");o.value=String(ch.number);o.textContent="Chapter "+ch.number+" — "+ch.title;chapterFilter.appendChild(o);});const initialNumber=params.get("section"),initialSection=initialNumber?data.sections.find(s=>s.number===initialNumber):null;if(initialSection)state.sectionId=initialSection.id;else if(params.get("chapter")&&chapterByNumber().has(params.get("chapter")))state.chapter=Number(params.get("chapter"));else if(state.view==="structure")state.chapter=1;else state.sectionId="section-9";if(state.chapter)chapterFilter.value=String(state.chapter);if(window.echarts){state.chart=echarts.init(chartEl,null,{renderer:"canvas"});window.addEventListener("resize",()=>state.chart&&state.chart.resize());}else{chartEl.innerHTML='<p class="atlas-fallback">The chart engine did not load. The full searchable section index and reader remain available below.</p>';chartPanel.classList.add("atlas-no-chart");}showStatus(data.counts.sections+" sections · "+data.counts.textualReferences+" explicit textual-reference records · "+data.counts.definedTermOccurrences+" defined-term occurrences · "+data.counts.amendmentActs+" enacted Amendment Acts · "+data.counts.amendmentEffects+" amendment effects. "+data.counts.unresolvedCommencementEffects+" commencement records remain unresolved.");renderInspector();renderSemanticList();switchView(state.view,false);updateUrl(true);}).catch(error=>{console.error("Constitutional Atlas failed to load:",error);showStatus("The Atlas data could not be loaded. The original Constitution contents and source links remain available.");chartEl.innerHTML='<p class="atlas-fallback">Atlas data unavailable. Please use the source contents and canonical section register.</p>';});}
search.addEventListener("input",()=>{state.search=search.value.trim();renderSearch();});
chapterFilter.addEventListener("change",()=>{const value=chapterFilter.value;if(value==="all"){state.chapter=null;state.sectionId=null;renderInspector();draw();updateUrl();}else selectChapter(Number(value));});
$("atlas-depth").addEventListener("change",e=>{state.depth=Number(e.target.value);if(state.view==="atlas")draw();});
$("atlas-defined-terms").addEventListener("change",e=>{state.showDefinedTerms=e.target.checked;if(state.view==="atlas")draw();});
$("atlas-amendment-effects").addEventListener("change",e=>{state.showAmendmentEffects=e.target.checked;if(state.view==="atlas")draw();});
document.querySelectorAll("[data-atlas-view]").forEach(button=>button.addEventListener("click",()=>switchView(button.dataset.atlasView)));
$("atlas-reset").addEventListener("click",()=>{search.value="";state.search="";chapterFilter.value="all";state.chapter=null;state.sectionId="section-9";state.amendmentId=null;state.depth=1;renderSearch();renderInspector();switchView("atlas");});
window.addEventListener("popstate",()=>{const p=new URLSearchParams(location.search);state.sectionId=null;state.chapter=null;state.amendmentId=null;if(p.get("section")){const s=state.data?.sections.find(x=>x.number===p.get("section"));if(s)state.sectionId=s.id;}if(p.get("chapter"))state.chapter=Number(p.get("chapter"));if(p.get("amendment"))state.amendmentId=p.get("amendment");switchView(p.get("view")||"atlas",false);renderInspector();if(state.view==="read")renderReader();});
load();
})();