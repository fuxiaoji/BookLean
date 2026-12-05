(() => {
  "use strict";
  const $ = id => document.getElementById(id);
  const packet = JSON.parse($("atlas-data").textContent);
  const offline = "<!doctype html>\n" + document.documentElement.outerHTML;
  const tr = {
    work:["作品","Work"],model:["模型","Model"],outline:["原著目录","Contents"],all:["全书","Whole book"],
    search:["搜索命题或主题","Search claims or topics"],fit:["适应","Fit"],export:["导出","Export"],evidence:["证据详情","Evidence"],
    ancestors:["上游","Upstream"],descendants:["下游","Downstream"],overview:["全书结构","Overview"],theory:["理论结构","Theory"],
    argument:["论证超图","Argument"],proof:["Lean 证明","Lean proof"],source:["原文","Source"],review:["复核","Review"],
    metrics:["指标","Metrics"],base:["V1 原始","V1 original"],repair:["V1 修复","V1 repair"],checked:["Lean 通过","Lean checked"],
    rejected:["复核否决","Review rejected"],open:["未解决","Open"],empirical:["经验判断","Empirical"],every:["全部证据","All evidence"],
    candidate:["待复核关系","Candidate relation"],inspected:["选段登记","Chapter samples"],indexed:["已索引","Indexed"],
    claims:["登记命题","Claims"],certs:["审计查询通过","Checked queries"],sourceReview:["独立复核通过","Accepted reviews"],
    compare:["切换对照模型","Switch comparison model"],unavailable:["暂无对应证据","No linked evidence"],
    location:["原文定位","Source location"],paraphrase:["登记释义","Registered paraphrase"],proofBody:["实际证明项","Elaborated proof term"],
    statementDeps:["声明依赖","Statement dependencies"],proofDeps:["实际证明依赖","Proof dependencies"],
    allDeps:["传递依赖","Transitive dependencies"],axioms:["公理闭包","Axiom closure"],contexts:["解释与适用条件","Interpretation and scope"],
    assumptions:["前提","Premises"],modelData:["模型与见证","Model and witness"],noTrace:["轨迹来自 Lean 重新解析源码时记录的目标，自动求解器内部搜索步骤未记录。","Goal states come from Lean re-elaboration. Internal tactic search is outside the trace."],
    tacticTrace:["Lean 战术目标","Lean tactic goals"],
    influence:["命题影响","Influence"],repairProfile:["最小修复与冲突贡献","Repairs and conflict contributions"],
    pick:["点击图节点或选中上方案例查看证据。","Select a node or a featured case to inspect its evidence."],
    numbers:["可比范围与分母见 JSON 导出","Export JSON for scopes and denominators"],
    sourceOnly:["原文目录链接","Open source index"],minimal:["最小冲突成员","Minimal conflict members"],
    filtered:["可见节点","Visible nodes"],showcase:["复核案例","Reviewed cases"],outside:["当前配方","Active model"],
    graph_empty:["当前筛选下没有节点","No nodes match this filter"],notice:["目录可包含机器索引章节，节点中的释义只覆盖已登记的选段。","Contents may include indexed chapters. Node paraphrases cover registered excerpts."],
  };
  const state = {book:Object.keys(packet.books).find(k=>k!=="capital_revision"), chapter:null, level:"overview",
    active:null, query:null, tab:"source", filter:"every", search:"", lang:0, variant:false, layer:"proof_direct", sectionGroup:null};
  const hue = {ink:"#193e68",checked:"#167374",rejected:"#ae3752",open:"#8d601e",empirical:"#715b88",
    candidate:"#5681a6", passage:"#8194aa"};
  let cy;
  const t = key => tr[key]?.[state.lang] || key;
  const book = () => packet.books[state.variant && state.book==="capital" ? "capital_revision" : state.book];
  const query = () => book().queries.find(item=>item.id===state.query);
  const claim = id => book().claims[id];
  const chapterOf = id => claim(id)?.chapter;
  const txt = (tag, value, cls) => {
    const el = document.createElement(tag);
    el.textContent = value ?? "";
    if (cls) el.className = cls;
    return el;
  };
  function button(label, action, selected = false) {
    const el = txt("button",label);
    el.type="button";
    if(selected) el.setAttribute("aria-selected","true");
    el.onclick=action;
    return el;
  }
  function line(parent, label, value, code=false) {
    if (value===undefined || value===null || value==="" || (Array.isArray(value)&&!value.length)) return;
    parent.append(txt("small",label), txt(code?"pre":"p",typeof value==="string"?value:JSON.stringify(value,null,2)));
  }
  function url(parent, target, label=t("sourceOnly")) {
    if (!/^https?:\/\//i.test(target||"")) return;
    const a=txt("a",label); a.href=target; a.target="_blank"; a.rel="noopener noreferrer";
    const p=txt("p",""); p.append(a); parent.append(p);
  }
  function src(parent, id) {
    const c=claim(id); if(!c) return;
    parent.append(txt("h3",id));
    line(parent,t("location"),c.source_span);
    url(parent,book().sources[c.source_id]?.url);
    line(parent,t("paraphrase"),c.paraphrase);
    line(parent,t("assumptions"),c.explicit_premises?.join("\n"));
    line(parent,t("contexts"),c.interpretations?.map(x=>x.description+(x.assumptions?.length?"\n"+x.assumptions.join("\n"):"")).join("\n\n"));
    line(parent,t("model"),[c.scope,c.time_context,c.modality].filter(Boolean).join("\n"));
  }
  const compact = (str,n=40) => str.length > n ? str.slice(0,n-1)+"…" : str;
  const node = (id,label,type,position,detail) => ({data:{id,label:compact(label),type,detail},position});
  const edge = (source,target,type) => ({data:{id:source+"|"+target+"|"+type,source,target,type}});
  function statusOf(c) {
    const results=book().queries.filter(q=>q.groups.some(p=>p.claim_id===c.claim_id)||q.conclusion_group?.claim_id===c.claim_id);
    if(c.claim_type==="empirical" || c.claim_type==="causal") return "empirical";
    if(results.some(q=>q.status==="checked")) return "checked";
    if(results.some(q=>q.status==="rejected")) return "rejected";
    return "open";
  }
  const tokens=(c)=>JSON.stringify(c).toLowerCase();
  function allows(c) {
    if(state.search&&!tokens(c).includes(state.search.toLowerCase())) return false;
    return state.filter==="every" || statusOf(c)===state.filter;
  }
  function overview() {
    let sections=book().sections.filter(s=> (!state.chapter||s.id===state.chapter)&&
      (state.filter==="every"&&!state.search || Object.values(book().claims).some(c=>c.chapter===s.id&&allows(c))));
    const groupKey=s=>(/^V[0-9]+\b/.exec(s.id)||[s.id])[0];
    const collapsed=new Map();
    if(state.sectionGroup) sections=sections.filter(s=>!s.claims&&groupKey(s)===state.sectionGroup);
    else if(sections.length>50) sections=sections.filter(s=>{
      if(s.claims) return true;
      const key=groupKey(s);
      collapsed.set(key,(collapsed.get(key)||0)+1);
      return false;
    });
    const cols=sections.length>25?5:4;
    const nodes=sections.map((s,i)=>node("s:"+s.id,
      s.id+(s.claims?" ["+s.claims+"] "+s.topics.slice(0,2).join(" / "):""),s.claims?"section":"passage",
      {x:(i%cols)*204,y:Math.floor(i/cols)*64},s.id));
    for(const [key,count] of collapsed) {
      const i=nodes.length;
      nodes.push(node("volume:"+key,key+" · "+count+" "+t("indexed"),"passage",{x:(i%cols)*204,y:Math.floor(i/cols)*64},key));
    }
    const linked=new Set(sections.map(s=>s.id));
    const edges=book().source_edges.flatMap(e=>{
      const a=chapterOf(e.to),b=chapterOf(e.from);
      return a&&b&&a!==b&&linked.has(a)&&linked.has(b)?[edge("s:"+a,"s:"+b,"candidate")]:[];
    });
    return [...nodes,...edges];
  }
  function theory() {
    const cs=Object.values(book().claims).filter(c=>(!state.chapter||c.chapter===state.chapter)&&allows(c));
    const linked=new Set(cs.map(c=>c.claim_id));
    const nodes=cs.map((c,i)=>node(c.claim_id,c.claim_id+" "+c.paraphrase,statusOf(c),
      {x:220*(i%4),y:Math.floor(i/4)*82},c.claim_id));
    const mids=[];
    for(const c of cs) {
      const prereq=book().source_edges.filter(e=>e.from===c.claim_id && linked.has(e.to));
      if(!prereq.length) continue;
      const pos=nodes.find(n=>n.data.id===c.claim_id).position;
      const id="inferred:"+c.claim_id;
      mids.push(node(id,"来源中的关联","candidate",{x:pos.x-57,y:pos.y-38},c.claim_id));
      mids.push(...prereq.map(e=>edge(e.to,id,"candidate")),edge(id,c.claim_id,"candidate"));
    }
    const concepts=book().concepts.filter(c=>cs.some(x=>x.concepts.includes(c.id))).slice(0,18);
    concepts.forEach((c,i)=>{
      const id="concept:"+c.id;
      mids.push(node(id,c.label||c.id,"passage",{x:(i%4)*220,y:-170+Math.floor(i/4)*24},c.id));
      for(const r of cs.filter(x=>x.concepts.includes(c.id))) mids.push(edge(id,r.claim_id,"definition"));
    });
    if(state.chapter) cs.forEach((c,i)=>{
      const id="passage:"+c.claim_id;
      mids.push(node(id,c.source_span,"passage",{x:-215,y:54*i},c.claim_id),edge(id,c.claim_id,"citation"));
    });
    return [...nodes,...mids];
  }
  function influence() {
    const all = theory();
    const links = Object.entries(book().metrics?.source_graph?.influence || {}).sort((a,b)=>b[1]-a[1]);
    const scores = new Map(links);
    const order = all.filter(item=>scores.has(item.data.id)).sort((a,b)=>scores.get(b.data.id)-scores.get(a.data.id));
    const visible = new Set(order.slice(0,20).map(item=>item.data.id));
    const displayed = all.filter(item=>visible.has(item.data.id)||item.data.id.startsWith("inferred:")&&visible.has(item.data.detail));
    const included = new Set(displayed.map(item=>item.data.id));
    for(const n of displayed) if(scores.has(n.data.id)) {
      n.data.label = compact(n.data.id + "  [" + scores.get(n.data.id) + "]",32);
    }
    return [...displayed,...all.filter(item=>included.has(item.data.source)&&included.has(item.data.target))];
  }
  function argument(q) {
    if (!q || !["every",q.status].includes(state.filter)) return [];
    const clauses=[...q.groups];
    if (q.id==="atlas_discrete_utility") clauses.push(
      {claim_id:"",id:"bundle",role:"assumption",expr:"A=1, B=2, budget=4"},
      {claim_id:"",id:"optimality",role:"lemma",expr:"BookLean.MicroSupplement.discreteOptimalInterior"});
    const h="q:"+q.id, col=230;
    const out=[node(h,q.title,q.status,{x:col,y:Math.max(0,(clauses.length-1)*39)},q.id)];
    clauses.forEach((g,i)=>{
      const id="g:"+g.id;
      const label=claim(g.claim_id)?.paraphrase || g.expr;
      out.push(node(id,label,q.core?.some(r=>r.id===g.id)?"rejected":g.role==="assumption"?"open":"premise",
        {x:0,y:i*78},g),edge(id,h,"supports"));
    });
    const end=q.conclusion_group;
    if(end || q.kind==="consistency" || q.kind==="equivalence" || q.id==="atlas_discrete_utility") {
      const label=q.id==="atlas_discrete_utility"?"MU₁/P₁ ≠ MU₂/P₂":end?claim(end.claim_id)?.paraphrase:
        q.result.status==="unsat"?"UNSAT":q.result.status==="sat"?"SAT":"UNKNOWN";
      const y=Math.max(0,(clauses.length-1)*39);
      out.push(node("result:"+q.id,label||q.title,q.status,{x:col*2,y},end||q.id),
        edge(h,"result:"+q.id,q.result.status==="sat"&&end?"refutation":"result"));
    }
    return out;
  }
  function theoremGraph(q) {
    if(!q || !["every",q.status].includes(state.filter)) return [];
    const roots=q.declarations.map(name=>book().formal[name]).filter(Boolean);
    const nodes=[], connections=[];
    const existing=new Set(roots.map(x=>x.name));
    let i=0;
    roots.forEach((root,j)=>{
      nodes.push(node(root.name,root.name.split(".").at(-1),"checked",{x:245,y:j*65},root.name));
      for(const name of root[state.layer] || []) {
        if(!existing.has(name)) {
          existing.add(name);
          nodes.push(node(name,name,"passage",{x:(i%2)*(-155),y:Math.floor(i/2)*44},name)); i++;
        }
        connections.push(edge(name,root.name,state.layer==="proof_direct"?"proof":"statement"));
      }
    });
    return [...nodes,...connections];
  }
  function activeClaim() {
    const active=state.active;
    return typeof active?.detail==="object"?active.detail.claim_id:active?.detail;
  }
  function showCase(qid, tab="source") {
    state.query=qid; state.level="argument"; state.active=null; state.chapter=null;
    state.tab=tab; state.filter="every"; refresh();
  }
  function renderInspector() {
    const root=$("inspect"), tabs=$("inspect-tabs"); root.replaceChildren(); tabs.replaceChildren();
    ["source","proof","review","metrics"].forEach(k=>tabs.append(button(t(k),()=>{
      state.tab=k; renderInspector();
    },state.tab===k)));
    const q=query(), cid=activeClaim();
    const formal=book().formal[cid];
    if(state.tab==="metrics") {
      const metrics=book().metrics;
      root.append(txt("h3",t("metrics")));
      line(root,t("indexed"),book().coverage.basis);
      if(metrics) {
        line(root,t("numbers"),metrics.summary||metrics.coverage);
        const cases=metrics.scopes||[];
        if(cases.length) {
          const pick=document.createElement("select");
          pick.setAttribute("aria-label",t("repairProfile"));
          cases.forEach((c,i)=>pick.append(new Option(c.case+" / "+c.scope,String(i))));
          const detail=txt("div","");
          const render=()=>{
            const c=cases[Number(pick.value)];
            detail.replaceChildren();
            line(detail,t("repairProfile"),{units:c.denominator,mus:c.mus,repair:c.minimum_repair,
              weighted:c.weighted_repair,shapley:c.shapley},true);
          };
          pick.onchange=render;root.append(pick,detail);render();
        }
      }
      return;
    }
    if(state.tab==="proof") {
      const names=formal?[formal.name]:q?.declarations||[];
      root.append(txt("p",t("noTrace")));
      for(const name of names) {
        const f=book().formal[name];
        root.append(txt("h3",name));
        line(root,t("proof"),f.code||f.type,true);
        line(root,t("proofBody"),f.value,true);
        line(root,t("statementDeps"),f.statement_direct.join(" · "));
        line(root,t("proofDeps"),f.proof_direct.join(" · "));
        line(root,t("allDeps"),String(f.proof_transitive?.length??0));
        line(root,t("axioms"),f.axioms.length?f.axioms.join(" · "):"∅");
        line(root,t("assumptions"),f.binders);
        if(f.tactic_trace?.length) {
          const trace=document.createElement("details");
          trace.append(txt("summary",t("tacticTrace")+" ("+f.tactic_trace.length+")"));
          for(const step of f.tactic_trace)
            line(trace,"L"+step.line+" "+step.syntax.trim(),step.before.join("\n")+"\n⇓\n"+(step.after.join("\n")||"∅"),true);
          root.append(trace);
        }
      }
      if (!names.length) root.append(txt("p",t("unavailable")));
      return;
    }
    if(state.tab==="review") {
      if(!q) return root.append(txt("p",t("pick")));
      root.append(txt("span",t(q.status),"badge "+q.status),txt("h3",q.title));
      line(root,t("review"),q.review?.notes || q.finding?.source_review || t("unavailable"));
      line(root,t("modelData"),q.result.assignment || q.result.activation_checks || q.result.status,true);
      const symbols=new Set([...q.groups,q.conclusion_group].filter(Boolean).flatMap(x=>x.expr.match(/[A-Za-z][A-Za-z_0-9]*/g)||[]));
      line(root,t("contexts"),Object.fromEntries(Object.entries(q.domains||{}).filter(([name])=>symbols.has(name))),true);
      line(root,t("minimal"),q.core?.map(a=>a.claim_id+" · "+a.expr).join("\n"));
      if(state.book==="capital") root.append(button(t("compare"),()=>switchVariant(!state.variant)));
      return;
    }
    if(state.active?.id?.startsWith("concept:")) {
      const c=book().concepts.find(item=>item.id===cid);
      if(c) {
        root.append(txt("h3",c.label));
        for(const d of c.definitions) {line(root,t("location"),d.source_span);line(root,t("paraphrase"),d.meaning);url(root,book().sources[d.source_id]?.url);}
      }
    } else if(claim(cid)) {
      src(root,cid);
      if(state.active?.detail?.expr) line(root,t("model"),state.active.detail.expr,true);
      const related=book().queries.filter(x=>x.groups.some(g=>g.claim_id===cid)||x.conclusion_group?.claim_id===cid);
      related.slice(0,14).forEach(x=>root.append(button(x.title,()=>showCase(x.id,"source"))));
    } else if(q) {
      root.append(txt("span",t(q.status),"badge "+q.status),txt("h3",q.title));
      url(root,q.source_url);
      line(root,t("contexts"),q.scope);
      if(state.active?.detail?.expr) line(root,t("model"),state.active.detail.expr,true);
      const ids=new Set([...q.groups.map(g=>g.claim_id),q.conclusion_group?.claim_id].filter(Boolean));
      for(const id of ids) src(root,id);
    } else if(state.chapter) {
      const s=book().sections.find(c=>c.id===state.chapter);
      root.append(txt("h3",state.chapter));
      for(const id of s?.sources||[]) {
        const b=book().sources[id];
        line(root,t("location"),b.locator||b.id); url(root,b.url);
      }
      Object.values(book().claims).filter(c=>c.chapter===state.chapter).forEach(c=>
        root.append(button(c.claim_id,()=>selectClaim(c.claim_id))));
    } else {
      root.append(txt("p",t("pick")),txt("p",t("notice"))); line(root,t("indexed"),book().coverage.basis);
    }
  }
  function selectClaim(id) {
    state.active={detail:id};state.level="theory";state.chapter=chapterOf(id);state.query=null;state.tab="source";
    refresh();
  }
  function switchVariant(value) {
    if (state.book!=="capital" || !packet.books.capital_revision) return;
    state.variant=value;
    const next=book().queries.find(q=>q.id===state.query) || book().queries.find(q=>q.id===book().showcase[0]);
    if(next) showCase(next.id,"review"); else refresh();
  }
  function renderGraph() {
    const q=query();
    const items=state.level==="overview"?overview():state.level==="theory"?theory():
      state.level==="argument"?argument(q):state.level==="influence"?influence():theoremGraph(q);
    if(cy) cy.destroy();
    $("graph").replaceChildren();
    const unique=[...new Map(items.map(x=>[x.data.id,x])).values()];
    cy=cytoscape({container:$("graph"),elements:unique,layout:{name:"preset",fit:true,padding:36},minZoom:.18,maxZoom:2.8,
      pixelRatio:1,wheelSensitivity:.25,style:[
      {selector:"node",style:{label:"data(label)","font-size":11.5,"font-family":"Segoe UI, Microsoft YaHei, sans-serif",
        "background-color":hue.ink,color:"white","text-valign":"center","text-halign":"center",
        shape:"round-rectangle",width:172,height:40,"text-wrap":"wrap","text-overflow-wrap":"anywhere",
        "text-max-width":149,"text-outline-width":0}},
      {selector:'node[type="section"]',style:{"background-color":"#dce9f6",color:"#173b66",height:41,
        "border-width":1,"border-color":"#a7bdd4"}},
      {selector:'node[type="premise"]',style:{"background-color":"#dbe9f6",color:"#173b66","border-width":1,"border-color":"#91aecb"}},
      ...["checked","rejected","open","empirical","candidate"].map(k=>({selector:'node[type="'+k+'"]',style:{"background-color":hue[k]}})),
      {selector:'node[type="passage"]',style:{"background-color":"#e3eaf3",color:"#29415b",height:34}},
      {selector:"edge",style:{width:1.7,"curve-style":"bezier","target-arrow-shape":"triangle",
        "line-color":"#708eaf","target-arrow-color":"#708eaf","arrow-scale":.85}},
      {selector:'edge[type="candidate"],edge[type="definition"]',style:{"line-style":"dashed",opacity:.6}},
      {selector:'edge[type="refutation"]',style:{"line-color":hue.rejected,"target-arrow-color":hue.rejected,width:2.5}},
      {selector:".dim",style:{opacity:.20}},{selector:":selected",style:{"border-width":3,"border-color":"#eeb948"}}
    ]});
    cy.on("tap","node",e=>{
      const d=e.target.data();
      state.active=d;
      if(d.id.startsWith("s:")) { state.chapter=d.detail;state.level="theory";state.query=null;refresh(); }
      else if(d.id.startsWith("volume:")) { state.sectionGroup=d.detail;state.chapter=null;refresh(); }
      else { if(state.level==="proof") state.tab="proof"; renderInspector(); }
    });
    if(!cy.nodes().length) $("graph").setAttribute("aria-label",t("graph_empty"));
    else $("graph").setAttribute("aria-label",t(state.level));
    $("selection-count").textContent=cy.nodes().length+" "+t("filtered");
    $("breadcrumb").textContent=[t(state.level),state.sectionGroup,state.chapter,q?.id].filter(Boolean).join(" / ");
  }
  function refresh() {
    document.documentElement.lang=state.lang?"en":"zh-CN";
    document.querySelectorAll("[data-t]").forEach(el=>el.textContent=t(el.dataset.t));
    $("lang").textContent=state.lang?"中文":"EN";
    $("book").replaceChildren(...Object.values(packet.books).filter(x=>x.key!=="capital_revision")
      .map(x=>new Option(x.title[state.lang],x.key,x.key===state.book,x.key===state.book)));
    $("variant").replaceChildren(new Option(t("base"),"base"),new Option(t("repair"),"repair"));
    $("variant").disabled=state.book!=="capital"||!packet.books.capital_revision;
    $("variant").value=state.variant?"repair":"base";
    const b=book();
    $("title").textContent=b.title[state.lang]; $("edition").textContent=b.edition;
    const cov=b.coverage, count=b.queries.filter(q=>q.verification?.verified).length;
    $("totals").replaceChildren();
    for(const [label,value] of [["claims",Object.keys(b.claims).length],["certs",count],["inspected",cov.read_chapters+"/"+cov.total_chapters],
      ["sourceReview",b.queries.filter(q=>q.review?.accepted).length]]) {
      const d=txt("div","","total");d.append(txt("strong",value),txt("span",t(label)));$("totals").append(d);
    }
    $("features").replaceChildren(...b.showcase.filter(id=>b.queries.some(q=>q.id===id)).map(id=>{
      const item=b.queries.find(q=>q.id===id);
      const a=button(state.lang?id:item.title,()=>showCase(id));
      a.title=item.title;a.dataset.status=item.status;return a;
    }));
    $("chapters").replaceChildren(...b.sections.filter(s=>!state.search || s.id.toLowerCase().includes(state.search.toLowerCase())||
      Object.values(b.claims).some(c=>c.chapter===s.id&&allows(c))).map(s=>{
      const el=button("",()=>{state.chapter=s.id;state.level="theory";state.active=null;state.query=null;state.tab="source";refresh();},s.id===state.chapter);
      el.title=s.topics?.join(" / ")||s.id;
      el.className="chapter";el.append(txt("span",s.id),txt("span",s.claims));return el;
    }));
    $("filter").replaceChildren(...["every","checked","open","rejected","empirical"]
      .map(k=>new Option(t(k),k,k===state.filter,k===state.filter)));
    $("views").replaceChildren(...["overview","theory","argument","proof","influence"].map(k=>button(t(k),()=>{
      state.level=k;
      if(k==="argument"||k==="proof") {
        if(!query()) state.query=b.showcase[0]||b.queries[0]?.id;
        if(k==="proof"&&!query()?.declarations.length) state.query=b.queries.find(q=>q.declarations.length)?.id;
      } else {state.query=null;state.active=null;}
      if(k==="proof"){state.tab="proof";state.active=null;}
      refresh();
    },k===state.level)));
    if(state.level==="proof") $("views").append(button(t(state.layer==="proof_direct"?"statementDeps":"proofDeps"),()=>{
      state.layer=state.layer==="proof_direct"?"statement_direct":"proof_direct";renderGraph();
    }));
    $("legend").replaceChildren(...["checked","candidate","rejected","open","empirical"].map(k=>{
      const s=txt("span",t(k)), dot=txt("i","","dot");dot.style.background=hue[k];s.prepend(dot);return s;
    }));
    renderGraph(); renderInspector();
  }
  function setFocus(direction) {
    let selected=cy.nodes(":selected");
    if(!selected.length && state.query) selected=cy.getElementById("q:"+state.query);
    if(!selected.length) return;
    const connected=direction==="up"?selected.predecessors():selected.successors();
    cy.elements().removeClass("dim");cy.elements().difference(connected.union(selected)).addClass("dim");
  }
  const escape=x=>String(x).replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&apos;"})[c]);
  function svg() {
    const bb=cy.elements().boundingBox({includeLabels:true});
    const nodes=cy.nodes().map(n=>{
      const p=n.position(),w=n.outerWidth(),h=n.outerHeight(),color=n.style("background-color");
      return `<g><rect x="${p.x-w/2}" y="${p.y-h/2}" width="${w}" height="${h}" rx="6" fill="${color}"/><text x="${p.x}" y="${p.y+4}" text-anchor="middle" font-size="10" fill="${n.style("color")}">${escape(compact(n.data("label"),23))}</text></g>`;
    }).join("");
    const edges=cy.edges().map(e=>{
      const a=e.source().position(),b=e.target().position(), len=Math.hypot(b.x-a.x,b.y-a.y)||1;
      return `<line x1="${a.x}" y1="${a.y}" x2="${b.x-(b.x-a.x)/len*90}" y2="${b.y-(b.y-a.y)/len*22}" stroke="#6786a8" marker-end="url(#a)"/>`;
    }).join("");
    return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="${bb.x1-24} ${bb.y1-24} ${bb.w+48} ${bb.h+48}"><defs><marker id="a" markerWidth="7" markerHeight="7" refX="6" refY="3" orient="auto"><path d="M0,0 L6,3 L0,6Z" fill="#6786a8"/></marker></defs>${edges}${nodes}</svg>`;
  }
  $("export").onchange=e=>{
    const kind=e.target.value, ext=kind.toLowerCase();
    if(!kind) return;
    const data=kind==="PNG"?cy.png({output:"blob",full:true,bg:"#eff5fb",scale:2}):
      new Blob([kind==="JSON"?JSON.stringify(book(),null,2):kind==="SVG"?svg():offline],
        {type:kind==="SVG"?"image/svg+xml":kind==="HTML"?"text/html":"application/json"});
    const a=document.createElement("a");a.href=URL.createObjectURL(data);a.download=book().key+"-atlas."+ext;a.click();
    setTimeout(()=>URL.revokeObjectURL(a.href),5000);e.target.value="";
  };
  $("book").onchange=e=>{state.book=e.target.value;state.variant=false;state.chapter=null;state.sectionGroup=null;state.query=null;state.level="overview";state.active=null;state.filter="every";refresh();};
  $("variant").onchange=e=>switchVariant(e.target.value==="repair");
  $("lang").onclick=()=>{state.lang=1-state.lang;refresh();};
  $("reset").onclick=()=>{state.chapter=null;state.sectionGroup=null;state.query=null;state.active=null;state.level="overview";state.filter="every";refresh();};
  $("filter").onchange=e=>{state.filter=e.target.value;renderGraph();};
  $("search").oninput=e=>{state.search=e.target.value;if(state.search){state.level="theory";state.chapter=null;state.query=null;}refresh();};
  $("fit").onclick=()=>{cy.elements().removeClass("dim");cy.fit(undefined,35);};
  $("zoom-in").onclick=()=>cy.zoom(cy.zoom()*1.15);
  $("zoom-out").onclick=()=>cy.zoom(cy.zoom()/1.15);
  $("ancestors").onclick=()=>setFocus("up");
  $("descendants").onclick=()=>setFocus("down");
  window.atlas={get cy(){return cy;},get state(){return {...state};},selectClaim,showCase};
  refresh();
})();
