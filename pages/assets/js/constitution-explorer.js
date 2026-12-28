(()=>{"use strict";
const root=document.getElementById("constitution-network");if(!root)return;
const search=document.getElementById("constitution-search"),filter=document.getElementById("chapter-filter"),indexRoot=document.getElementById("constitution-index"),detail=document.getElementById("section-detail"),stats=document.getElementById("explorer-stats"),reset=document.getElementById("explorer-reset"),sourceBase="https://github.com/zharia/legal-za-south-africa-constitution/blob/master/en/";
let chapters=[],pathways=[],chart=null,selectedId=null,query="",chapterFilter="all";
const initialParams=new URLSearchParams(window.location.search);
const initialChapter=initialParams.get("chapter")||"all";
const initialSection=initialParams.get("section")||"";
const esc=v=>String(v).replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
const norm=v=>String(v).toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g,"");
const matches=s=>{const c=chapters.find(x=>x.number===s.chapter);return(!query||norm([s.number,s.title,c.title].join(" ")).includes(norm(query)))&&(chapterFilter==="all"||String(s.chapter)===chapterFilter)};
const url=s=>sourceBase+s.file+"#L"+s.line;
function renderDetail(item){
 if(item.type==="chapter"){detail.innerHTML='<span class="kicker">Chapter '+item.number+'</span><h3>'+esc(item.title.replace(/^Chapter \d+: /,""))+'</h3><p class="detail-range">Sections '+esc(item.range||"as listed in source")+'</p><p>This chapter contains '+item.sections.length+' indexed provisions in the repository contents.</p><div class="detail-actions"><a href="'+sourceBase+item.file+'">Open chapter source ↗</a></div>';return;}
 const ch=chapters.find(c=>c.number===item.chapter);
 detail.innerHTML='<span class="kicker">'+(item.sourceHeading?"Source heading":"Section "+esc(item.number))+' · Chapter '+item.chapter+'</span><h3>'+esc(item.title)+'</h3><p class="detail-range">'+esc(ch.title.replace(/^Chapter \d+: /,""))+'</p><p class="detail-explainer">This entry identifies the provision in the repository contents index. Open the source to read its complete wording and surrounding context.</p><div class="detail-actions"><a href="'+url(item)+'" target="_blank" rel="noopener">Read section in source ↗</a><button type="button" id="copy-section-link">Copy section link</button></div>';
 document.getElementById("copy-section-link")?.addEventListener("click",async e=>{try{await navigator.clipboard.writeText(url(item));e.currentTarget.textContent="Link copied";}catch(_){e.currentTarget.textContent="Copy unavailable";}});
}
function choose(item){selectedId=item.id;renderDetail(item);document.querySelectorAll("[data-node-id]").forEach(el=>{if(el.dataset.nodeId===selectedId)el.setAttribute("aria-current","true");else el.removeAttribute("aria-current");});}
function renderIndex(){
 indexRoot.innerHTML="";
 chapters.filter(c=>chapterFilter==="all"||String(c.number)===chapterFilter).forEach(ch=>{
 const sections=ch.sections.filter(matches);if(query&&!sections.length)return;
 const group=document.createElement("details");group.className="chapter-index-group";group.open=Boolean(query)||chapterFilter!=="all"||ch.number===2;
 const summary=document.createElement("summary");summary.innerHTML='<span><b>'+String(ch.number).padStart(2,"0")+'</b> '+esc(ch.title.replace(/^Chapter \d+: /,""))+'</span><small>'+sections.length+' provisions</small>';group.appendChild(summary);
 const list=document.createElement("div");list.className="section-link-list";
 sections.forEach(s=>{const b=document.createElement("button");b.type="button";b.className="section-link";b.dataset.nodeId=s.id;b.innerHTML='<span class="section-number">'+(s.sourceHeading?"Heading":"§ "+esc(s.number))+'</span><span>'+esc(s.title)+'</span><span class="section-arrow" aria-hidden="true">↗</span>';b.addEventListener("click",()=>choose(s));list.appendChild(b);});
 group.appendChild(list);indexRoot.appendChild(group);
 });
 if(!indexRoot.children.length)indexRoot.innerHTML='<p class="small-note">No provisions match that search. Try a broader term or reset the chapter filter.</p>';
}
function graphData(){
 const visible=chapters.filter(c=>chapterFilter==="all"||String(c.number)===chapterFilter),nodes=[],links=[];
 visible.forEach(ch=>{nodes.push({id:ch.id,name:ch.title.replace(/^Chapter \d+: /,""),category:0,symbolSize:30,type:"chapter",number:ch.number,draggable:true,itemStyle:{color:"#d8a846",borderColor:"#fff1c8",borderWidth:2}});
 ch.sections.filter(matches).forEach(s=>{s.chartIndex=nodes.length;nodes.push({id:s.id,name:s.number+". "+s.title,category:1,symbolSize:9,type:"section",number:s.number,chapter:ch.number,title:s.title,draggable:true,itemStyle:{color:ch.number===2?"#78b9d7":"#6c91aa"}});links.push({source:ch.id,target:s.id,lineStyle:{color:"rgba(120,153,174,.27)",width:1}});});});
 const byNum=new Map();nodes.filter(n=>n.type==="section").forEach(n=>{if(!byNum.has(String(n.number).toLowerCase()))byNum.set(String(n.number).toLowerCase(),n);});
 pathways.forEach(path=>{const p=path.map(v=>String(v).replace(/^s/i,""));for(let i=1;i<p.length;i++){const a=byNum.get(p[i-1].toLowerCase()),b=byNum.get(p[i].toLowerCase());if(a&&b)links.push({source:a.id,target:b.id,lineStyle:{color:"rgba(230,179,74,.55)",width:1.7,curveness:.12}});}});
 nodes.forEach((n,i)=>{if(n.type==="chapter")n.chartIndex=i;});return{nodes,links};
}
function draw(){if(!chart)return;const d=graphData();chart.setOption({animationDuration:450,aria:{enabled:true,decal:{show:true}},tooltip:{trigger:"item",backgroundColor:"#071a2b",borderColor:"#39546a",textStyle:{color:"#f5f2eb"},formatter:p=>p.dataType==="node"?(p.data.type==="chapter"?esc(p.data.name):(p.data.number==="—"?"<b>Source heading</b>":"<b>§ "+esc(p.data.number)+"</b>")+"<br>"+esc(p.data.title)):""},series:[{type:"graph",layout:"force",data:d.nodes,links:d.links,categories:[{name:"Chapter"},{name:"Section"}],roam:true,draggable:true,focusNodeAdjacency:true,center:["50%","50%"],zoom:.32,scaleLimit:{min:.08,max:4},label:{show:true,position:"right",color:"#f4f1e9",fontSize:11,formatter:p=>p.data.type==="chapter"?p.data.name:""},lineStyle:{opacity:.65,curveness:.08},emphasis:{focus:"adjacency",lineStyle:{width:2,opacity:1},label:{show:true,fontSize:12}},force:{repulsion:125,gravity:.09,edgeLength:[24,90],layoutAnimation:true},symbol:"circle"}]},true);chart.off("click");chart.on("click",p=>{if(p.dataType!=="node")return;const item=p.data.type==="chapter"?chapters.find(c=>c.number===p.data.number):chapters.flatMap(c=>c.sections).find(s=>s.id===p.data.id);if(item)choose(item);});}
function refresh(){renderIndex();draw();const total=chapters.reduce((n,c)=>n+c.sections.filter(matches).length,0);stats.innerHTML="<span><strong>"+total+"</strong> index entries shown</span><span><strong>"+chapters.length+"</strong> chapters</span><span>Gold lines indicate editorial thematic pathways</span>";}
fetch(root.dataset.indexUrl || "/assets/data/constitution-map.json").then(r=>{if(!r.ok)throw Error("Index unavailable");return r.json();}).then(data=>{
 try{
 chapters=data.chapters.map(c=>({...c,type:"chapter",sections:c.sections.map(s=>({...s,chapter:c.number,file:c.file,type:"section"}))}));pathways=data.pathways||[];
 chapters.forEach(c=>{const o=document.createElement("option");o.value=String(c.number);o.textContent="Chapter "+c.number+" — "+c.title.replace(/^Chapter \d+: /,"");filter.appendChild(o);});
 if(initialChapter!=="all"&&chapters.some(c=>String(c.number)===initialChapter)){chapterFilter=initialChapter;filter.value=initialChapter;}
 if(initialSection){query=initialSection;search.value=initialSection;}
 if(window.echarts){chart=echarts.init(root,null,{renderer:"canvas"});draw();window.addEventListener("resize",()=>chart&&chart.resize());}else root.innerHTML='<p class="chart-unavailable">The network view could not load. The searchable chapter index remains available.</p>';
 refresh();
 const initialItem=initialSection?chapters.find(c=>String(c.number)===initialChapter)?.sections.find(s=>String(s.number)===initialSection):null;
 if(initialItem)choose(initialItem);else if(initialChapter!=="all"){const chapter=chapters.find(c=>String(c.number)===initialChapter);if(chapter)choose(chapter);}else{const rights=chapters.find(c=>c.number===2);if(rights)renderDetail(rights);}
}catch(error){console.error("Constitution explorer rendering failed:",error);stats.textContent="The constitutional index loaded, but the explorer could not render.";root.innerHTML='<p class="chart-unavailable">The index is available, but the visual map could not be rendered. See the browser console for the rendering error.</p>';}
}).catch(error=>{console.error("Constitutional index request failed:",error);stats.textContent="The constitutional index could not be loaded.";root.innerHTML='<p class="chart-unavailable">The index request failed. Check the network request for constitution-map.json.</p>';});
search.addEventListener("input",()=>{query=search.value.trim();refresh();});filter.addEventListener("change",()=>{chapterFilter=filter.value;refresh();});
reset.addEventListener("click",()=>{search.value="";filter.value="all";query="";chapterFilter="all";selectedId=null;refresh();detail.innerHTML='<span class="kicker">Selected provision</span><p class="detail-empty">Choose a chapter or section in the map or list to inspect it here.</p>';});
})();