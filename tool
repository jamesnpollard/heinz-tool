import { useState, useRef } from "react";

// ─── Heinz Logo (embedded) ────────────────────────────────────────────────
const HEINZ_LOGO = "data:image/png;base64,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AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAH/9k=";

// ─── Brand palette ────────────────────────────────────────────────────────
const H = {
  red:     "#C8102E",
  navy:    "#0A0F2C",
  white:   "#FFFFFF",
  offwhite:"#F8F7F4",
  light:   "#EEE9E2",
  border:  "#DDD8D0",
  text:    "#1A1A2E",
  muted:   "#6B6B80",
  subtle:  "#9494A8",
  green:   "#16A34A",
  amber:   "#D97706",
  red2:    "#DC2626",
  greenBg: "#F0FDF4",
  amberBg: "#FFFBEB",
  redBg:   "#FEF2F2",
};

const scoreColor = (s) => s >= 4 ? H.green : s >= 3 ? H.amber : H.red2;
const verdictColor = (v) => {
  if (!v) return H.muted;
  const vl = v.toLowerCase();
  if (vl.includes("go deep")) return H.green;
  if (vl.includes("explore")) return H.amber;
  return H.red2;
};
const verdictBg = (v) => {
  if (!v) return H.light;
  const vl = v.toLowerCase();
  if (vl.includes("go deep")) return H.greenBg;
  if (vl.includes("explore")) return H.amberBg;
  return H.redBg;
};
const cleanKey = (k) => k ? k.replace(/[^\x20-\x7E]/g,"").trim() : "";
const weightedScore = (scores, weights) => {
  const total = Object.values(weights).reduce((a,b)=>a+b,0);
  return Object.entries(scores).reduce((acc,[k,v])=>acc+(v*(weights[k]||0))/total,0);
};
const isHeinzExisting = (cat) => ["ketchup","tomato sauce","mayonnaise","pasta sauce","baked beans","soups","salad cream","brown sauce","mustard","bbq sauce","gravy"].some(h=>cat.toLowerCase().includes(h));

const getSeedCategories = (platformName) => {
  const name = platformName.toLowerCase();
  const map = {
    "air fryer":["Air fryer glazes & coatings","Crispy coating mixes","Air fryer dipping sauces","Squeeze bottle finishing sauces"],
    "scratch":["Premium cooking sauces","Flavour bases & pastes","Recipe starters","Finishing glazes"],
    "fakeaway":["Street food condiments","Hot honey sauces","Takeaway-style cooking sauces","Korean & Mexican sauces"],
    "heat":["Hot sauces","Chilli condiments","Spice blends","Hot honey range"],
    "chicken":["Chicken marinades","Roasting glazes","Wing sauces","Chicken coatings"],
    "flavour":["Global cooking sauces","Seasoning blends","Finishing sauces","International marinades"],
    "health":["Better-for-you condiments","Clean label sauces","Reduced sugar variants","Functional cooking bases"],
  };
  for (const [k,v] of Object.entries(map)) { if (name.includes(k)) return v; }
  return [];
};

const DEFAULT_TRENDS = [
  "Protein","Chicken as primary protein","GLP-1 influenced eating",
  "Air fryer cooking","Scratch-plus cooking","One-pan cooking",
  "Batch cooking & meal prep","BBQ & outdoor cooking",
  "Hot & spicy flavours","Mexican cuisine","Korean cuisine",
  "Middle Eastern cuisine","Global flavour exploration",
  "Fakeaway / restaurant-at-home","Clean label / additive-free",
  "Reduced ultra-processed foods","Gut health & microbiome",
  "Flexitarian eating","Family meal simplification","Convenience shortcuts",
  "Fermented flavours","Smoked flavours","Hot honey & sweet heat",
];

const TREND_DIMS = ["Growth","Scale","Durability","Heinz Relevance","Addressability"];
const CAT_DIMS = ["Category Attractiveness","Brand Stretch","Manufacturing Fit","International Scalability","Whitespace"];
const DEFAULT_TREND_WEIGHTS = {Growth:15,Scale:20,Durability:20,"Heinz Relevance":20,Addressability:25};
const DEFAULT_CAT_WEIGHTS = {"Category Attractiveness":25,"Brand Stretch":20,"Manufacturing Fit":15,"International Scalability":20,Whitespace:20};
const VALIDATION = {
  Growth:"Google Trends UK, Exploding Topics, Mintel",
  Scale:"Kantar Worldpanel, IGD Shopper Vista, ONS",
  Durability:"Mintel Consumer Lifestyle, demographic data",
  "Heinz Relevance":"Internal brand tracking, Euromonitor",
  Addressability:"KHC capability audit, manufacturing footprint",
};

// ─── Sub-components ───────────────────────────────────────────────────────

const ScoreBar = ({score, weight}) => (
  <div style={{display:"flex",alignItems:"center",gap:8}}>
    <div style={{flex:1,background:H.light,borderRadius:4,height:7,overflow:"hidden"}}>
      <div style={{width:`${(score/5)*100}%`,height:"100%",background:scoreColor(score),borderRadius:4,transition:"width 0.4s"}}/>
    </div>
    <span style={{color:scoreColor(score),fontWeight:700,fontSize:13,minWidth:18}}>{score}</span>
    {weight&&<span style={{color:H.subtle,fontSize:10}}>({weight}%)</span>}
  </div>
);

const Badge = ({children, color, bg, border}) => (
  <span style={{background:bg||color+"18",color,border:`1px solid ${border||color+"44"}`,borderRadius:20,padding:"3px 10px",fontSize:11,fontWeight:600,display:"inline-block"}}>{children}</span>
);

const ConfBadge = ({conf}) => {
  const c = conf==="High"?H.green:conf==="Medium"?H.amber:H.muted;
  return <Badge color={c}>{conf||"–"}</Badge>;
};

const Sel = ({value,onChange,options,label}) => (
  <div style={{display:"flex",flexDirection:"column",gap:3}}>
    <div style={{fontSize:9,textTransform:"uppercase",letterSpacing:"0.08em",color:H.muted}}>{label}</div>
    <select value={value} onChange={e=>onChange(e.target.value)} style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:6,padding:"5px 8px",color:H.text,fontSize:11,outline:"none",cursor:"pointer"}}>
      {options.map(o=><option key={o.value} value={o.value}>{o.label}</option>)}
    </select>
  </div>
);

const WeightEditor = ({label,weights,setWeights,dims,adjustWeight}) => (
  <div style={{background:H.offwhite,border:`1px solid ${H.border}`,borderRadius:8,padding:"14px 16px",marginBottom:12}}>
    <div style={{fontSize:11,textTransform:"uppercase",letterSpacing:"0.1em",color:H.muted,marginBottom:10}}>{label}</div>
    {dims.map(d=>(
      <div key={d} style={{display:"flex",alignItems:"center",gap:8,marginBottom:8}}>
        <div style={{fontSize:12,color:H.text,minWidth:180}}>{d}</div>
        <button onClick={()=>adjustWeight(setWeights,weights,d,-5)} style={{background:H.light,border:`1px solid ${H.border}`,color:H.muted,width:24,height:24,borderRadius:4,cursor:"pointer",fontSize:14,display:"flex",alignItems:"center",justifyContent:"center"}}>−</button>
        <div style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:4,padding:"2px 10px",minWidth:42,textAlign:"center",fontSize:13,fontWeight:700,color:H.text}}>{weights[d]}%</div>
        <button onClick={()=>adjustWeight(setWeights,weights,d,5)} style={{background:H.light,border:`1px solid ${H.border}`,color:H.muted,width:24,height:24,borderRadius:4,cursor:"pointer",fontSize:14,display:"flex",alignItems:"center",justifyContent:"center"}}>+</button>
        <div style={{flex:1,background:H.light,borderRadius:4,height:6,overflow:"hidden"}}>
          <div style={{width:`${weights[d]}%`,height:"100%",background:H.red,borderRadius:4,transition:"width 0.2s"}}/>
        </div>
      </div>
    ))}
    <div style={{fontSize:11,color:Object.values(weights).reduce((a,b)=>a+b,0)===100?H.green:H.red2,marginTop:4}}>
      Total: {Object.values(weights).reduce((a,b)=>a+b,0)}% {Object.values(weights).reduce((a,b)=>a+b,0)===100?"✓":"← must equal 100%"}
    </div>
  </div>
);

// ─── Bubble Chart ─────────────────────────────────────────────────────────
const TREND_OPTS = [
  {value:"Growth",label:"Growth"},{value:"Scale",label:"Scale"},
  {value:"Durability",label:"Durability"},{value:"Heinz Relevance",label:"Heinz Relevance"},
  {value:"Addressability",label:"Addressability"},{value:"weighted",label:"Weighted Score"},
];
const CAT_OPTS = [
  {value:"Category Attractiveness",label:"Category Attractiveness"},
  {value:"Brand Stretch",label:"Brand Stretch"},
  {value:"Manufacturing Fit",label:"Manufacturing Fit"},
  {value:"International Scalability",label:"International Scalability"},
  {value:"Whitespace",label:"Whitespace"},
  {value:"weighted",label:"Weighted Score"},
];

function BubbleChart({items,xKey,yKey,sizeKey,colorFn,labelFn,getVal,xLabel,yLabel,legendItems}) {
  const [tooltip,setTooltip] = useState(null);
  const svgRef = useRef(null);
  const PAD={l:55,r:15,t:25,b:45};
  const W=520,H=390;
  const iW=W-PAD.l-PAD.r, iH=H-PAD.t-PAD.b;
  const midX=PAD.l+iW/2, midY=PAD.t+iH/2;
  const toX=(v)=>PAD.l+((v-1)/4)*iW;
  const toY=(v)=>PAD.t+iH-((v-1)/4)*iH;
  const toR=(v)=>9+((v-1)/4)*14;

  return (
    <div style={{position:"relative"}}>
      <svg ref={svgRef} viewBox={`0 0 ${W} ${H}`} style={{width:"100%",maxWidth:W,display:"block",margin:"0 auto"}}>
        <rect x={PAD.l} y={PAD.t} width={iW/2} height={iH/2} fill={H.muted} opacity="0.06" rx="3"/>
        <rect x={midX} y={PAD.t} width={iW/2} height={iH/2} fill={H.green} opacity="0.06" rx="3"/>
        <rect x={PAD.l} y={midY} width={iW/2} height={iH/2} fill="#000" opacity="0.03" rx="3"/>
        <rect x={midX} y={midY} width={iW/2} height={iH/2} fill={H.amber} opacity="0.06" rx="3"/>
        <text x={PAD.l+iW/4} y={PAD.t+14} textAnchor="middle" fill={H.muted} fontSize="9">Watch</text>
        <text x={PAD.l+iW*3/4} y={PAD.t+14} textAnchor="middle" fill={H.green} fontSize="9" fontWeight="700">Priority</text>
        <text x={PAD.l+iW/4} y={H-PAD.b-6} textAnchor="middle" fill={H.muted} fontSize="9">Low priority</text>
        <text x={PAD.l+iW*3/4} y={H-PAD.b-6} textAnchor="middle" fill={H.amber} fontSize="9">Explore</text>
        <line x1={PAD.l} y1={H-PAD.b} x2={W-PAD.r} y2={H-PAD.b} stroke={H.border} strokeWidth="1.5"/>
        <line x1={PAD.l} y1={PAD.t} x2={PAD.l} y2={H-PAD.b} stroke={H.border} strokeWidth="1.5"/>
        <line x1={midX} y1={PAD.t} x2={midX} y2={H-PAD.b} stroke={H.border} strokeWidth="0.8" strokeDasharray="4,3"/>
        <line x1={PAD.l} y1={midY} x2={W-PAD.r} y2={midY} stroke={H.border} strokeWidth="0.8" strokeDasharray="4,3"/>
        {[1,2,3,4,5].map(v=>(
          <g key={v}>
            <line x1={toX(v)} y1={H-PAD.b} x2={toX(v)} y2={H-PAD.b+4} stroke={H.border} strokeWidth="1"/>
            <text x={toX(v)} y={H-PAD.b+13} textAnchor="middle" fill={H.subtle} fontSize="8">{v}</text>
            <line x1={PAD.l-4} y1={toY(v)} x2={PAD.l} y2={toY(v)} stroke={H.border} strokeWidth="1"/>
            <text x={PAD.l-6} y={toY(v)+3} textAnchor="end" fill={H.subtle} fontSize="8">{v}</text>
          </g>
        ))}
        <text x={PAD.l+iW/2} y={H-3} textAnchor="middle" fill={H.muted} fontSize="10" fontWeight="600">{xLabel} →</text>
        <text x={14} y={PAD.t+iH/2} textAnchor="middle" fill={H.muted} fontSize="10" fontWeight="600" transform={`rotate(-90,14,${PAD.t+iH/2})`}>{yLabel} →</text>
        {[...items].sort((a,b)=>getVal(b,sizeKey)-getVal(a,sizeKey)).map((r,i)=>{
          const xv=getVal(r,xKey), yv=getVal(r,yKey), sv=getVal(r,sizeKey);
          const cx=toX(xv), cy=toY(yv), radius=toR(sv);
          const fill=colorFn(r);
          const label=labelFn(r);
          return (
            <g key={i} style={{cursor:"pointer"}}
              onMouseEnter={(e)=>setTooltip({r,x:cx,y:cy,xv,yv,sv,fill})}
              onMouseLeave={()=>setTooltip(null)}>
              <circle cx={cx} cy={cy} r={radius} fill={fill} opacity="0.8" stroke={H.white} strokeWidth="1.5"/>
              <text x={cx} y={cy+4} textAnchor="middle" fill={H.white} fontSize="7" fontWeight="700">{sv.toFixed(1)}</text>
              <text x={cx} y={cy+radius+10} textAnchor="middle" fill={H.text} fontSize="7.5" fontWeight="500">{label}</text>
            </g>
          );
        })}
        {legendItems.map(([l,c],i)=>(
          <g key={l}>
            <circle cx={PAD.l+i*110} cy={H-6} r={4} fill={c} opacity="0.8"/>
            <text x={PAD.l+i*110+8} y={H-2} fill={H.muted} fontSize="8">{l}</text>
          </g>
        ))}
      </svg>
      {tooltip&&(
        <div style={{position:"absolute",left:"50%",top:"10%",transform:"translateX(-50%)",background:H.white,border:`1px solid ${H.border}`,borderRadius:10,padding:"14px 16px",minWidth:220,boxShadow:"0 8px 32px rgba(0,0,0,0.12)",zIndex:10,pointerEvents:"none"}}>
          <div style={{fontWeight:700,fontSize:13,color:H.text,marginBottom:6}}>{tooltip.r.trend||tooltip.r.category}</div>
          <div style={{fontSize:11,color:H.muted,marginBottom:8}}>{tooltip.r.platform||""}</div>
          <div style={{display:"flex",gap:12,marginBottom:8}}>
            <div><div style={{fontSize:9,color:H.subtle,textTransform:"uppercase"}}>X — {xKey}</div><div style={{fontWeight:700,color:scoreColor(tooltip.xv),fontSize:15}}>{tooltip.xv.toFixed(1)}</div></div>
            <div><div style={{fontSize:9,color:H.subtle,textTransform:"uppercase"}}>Y — {yKey}</div><div style={{fontWeight:700,color:scoreColor(tooltip.yv),fontSize:15}}>{tooltip.yv.toFixed(1)}</div></div>
            <div><div style={{fontSize:9,color:H.subtle,textTransform:"uppercase"}}>Size — {sizeKey}</div><div style={{fontWeight:700,color:scoreColor(tooltip.sv),fontSize:15}}>{tooltip.sv.toFixed(1)}</div></div>
          </div>
          {(tooltip.r.verdict||tooltip.r.summary)&&<div style={{fontSize:11,color:verdictColor(tooltip.r.verdict||""),fontWeight:600}}>{tooltip.r.verdict||""}</div>}
          {tooltip.r.opportunity_hypothesis&&<div style={{fontSize:11,color:H.muted,marginTop:4,fontStyle:"italic"}}>💡 {tooltip.r.opportunity_hypothesis.slice(0,80)}…</div>}
        </div>
      )}
    </div>
  );
}

function ChartsTab({sTrends,sCats}) {
  const [tX,setTX]=useState("Addressability");
  const [tY,setTY]=useState("Growth");
  const [tS,setTS]=useState("Durability");
  const [cX,setCX]=useState("Brand Stretch");
  const [cY,setCY]=useState("Category Attractiveness");
  const [cS,setCS]=useState("weighted");

  const getTVal=(r,k)=>k==="weighted"?parseFloat(r.weighted)||3:r.scores?.[k]||3;
  const getCVal=(r,k)=>k==="weighted"?parseFloat(r.weighted)||3:r.scores?.[k]||3;
  const tColor=(r)=>r.confidence==="High"?H.green:r.confidence==="Medium"?H.amber:H.muted;
  const cColor=(r)=>{const v=(r.verdict||"").toLowerCase();return v.includes("go deep")?H.green:v.includes("explore")?H.amber:H.red2;};
  const tLabel=(r)=>r.trend.length>16?r.trend.slice(0,15)+"…":r.trend;
  const cLabel=(r)=>r.category.length>16?r.category.slice(0,15)+"…":r.category;
  const ss={display:"flex",gap:12,flexWrap:"wrap",marginBottom:16,alignItems:"flex-end",padding:"12px 14px",background:H.offwhite,borderRadius:8,border:`1px solid ${H.border}`};

  return (
    <div style={{paddingTop:4}}>
      <div style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:12,padding:"18px 20px",marginBottom:20,boxShadow:"0 1px 4px rgba(0,0,0,0.06)"}}>
        <div style={{fontWeight:700,fontSize:15,color:H.navy,marginBottom:12,fontFamily:"Georgia,serif"}}>Trend Landscape</div>
        <div style={ss}>
          <Sel label="X Axis" value={tX} onChange={setTX} options={TREND_OPTS}/>
          <Sel label="Y Axis" value={tY} onChange={setTY} options={TREND_OPTS}/>
          <Sel label="Bubble Size" value={tS} onChange={setTS} options={TREND_OPTS}/>
          <div style={{fontSize:10,color:H.muted,alignSelf:"flex-end",paddingBottom:2}}>Colour = Confidence level</div>
        </div>
        <BubbleChart items={sTrends} xKey={tX} yKey={tY} sizeKey={tS} colorFn={tColor} labelFn={tLabel} getVal={getTVal} xLabel={tX} yLabel={tY} legendItems={[["High confidence",H.green],["Medium",H.amber],["Low",H.muted]]}/>
      </div>
      <div style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:12,padding:"18px 20px",marginBottom:20,boxShadow:"0  1px 4px rgba(0,0,0,0.06)"}}>
        <div style={{fontWeight:700,fontSize:15,color:H.navy,marginBottom:12,fontFamily:"Georgia,serif"}}>Category Opportunity Landscape</div>
        <div style={ss}>
          <Sel label="X Axis" value={cX} onChange={setCX} options={CAT_OPTS}/>
          <Sel label="Y Axis" value={cY} onChange={setCY} options={CAT_OPTS}/>
          <Sel label="Bubble Size" value={cS} onChange={setCS} options={CAT_OPTS}/>
          <div style={{fontSize:10,color:H.muted,alignSelf:"flex-end",paddingBottom:2}}>Colour = Verdict</div>
        </div>
        <BubbleChart items={sCats} xKey={cX} yKey={cY} sizeKey={cS} colorFn={cColor} labelFn={cLabel} getVal={getCVal} xLabel={cX} yLabel={cY} legendItems={[["Go deep",H.green],["Explore further",H.amber],["Stop",H.red2]]}/>
      </div>
      <div style={{background:H.offwhite,border:`1px solid ${H.border}`,borderRadius:8,padding:"12px 16px",fontSize:12,color:H.muted,lineHeight:1.7}}>
        <strong style={{color:H.text}}>How to read</strong> — Top-right = high on both axes = priority territory. Hover over any bubble for full scores and details. Use the dropdowns to explore different combinations — e.g. swap X to Whitespace to see where gaps exist vs. where Heinz is strong. Bubble size shows a third dimension of your choice.
      </div>
    </div>
  );
}

// ─── Main component ───────────────────────────────────────────────────────
export default function HeinzTool() {
  const [apiKey,setApiKey]=useState("");
  const [showKey,setShowKey]=useState(false);
  const [trends,setTrends]=useState(DEFAULT_TRENDS);
  const [newTrend,setNewTrend]=useState("");
  const [selected,setSelected]=useState([]);
  const [phase,setPhase]=useState("input");
  const [activeTab,setActiveTab]=useState("trends");
  const [trendWeights,setTrendWeights]=useState(DEFAULT_TREND_WEIGHTS);
  const [catWeights,setCatWeights]=useState(DEFAULT_CAT_WEIGHTS);
  const [showWeights,setShowWeights]=useState(false);
  const [trendResults,setTrendResults]=useState([]);
  const [trendHierarchy,setTrendHierarchy]=useState([]);
  const [platforms,setPlatforms]=useState([]);
  const [catResults,setCatResults]=useState([]);
  const [blindSpots,setBlindSpots]=useState([]);
  const [stage,setStage]=useState(0);
  const [loadingMsg,setLoadingMsg]=useState("");
  const [progress,setProgress]=useState({done:0,total:0});
  const [expandedKey,setExpandedKey]=useState(null);
  const [expandAll,setExpandAll]=useState(false);
  const [platformEdits,setPlatformEdits]=useState([]);
  const [newCatInputs,setNewCatInputs]=useState({});
  const [catFilter,setCatFilter]=useState("");
  const [notes,setNotes]=useState({});

  const toggle=(t)=>setSelected(p=>p.includes(t)?p.filter(x=>x!==t):[...p,t]);
  const addTrend=()=>{const t=newTrend.trim();if(t&&!trends.includes(t)){setTrends(p=>[...p,t]);setNewTrend("");}};
  const removeTrend=(t)=>{setTrends(p=>p.filter(x=>x!==t));setSelected(p=>p.filter(x=>x!==t));};

  const adjustWeight=(setter,weights,dim,delta)=>{
    const others=Object.keys(weights).filter(k=>k!==dim);
    const newVal=Math.max(5,Math.min(50,weights[dim]+delta));
    const diff=newVal-weights[dim];
    const totalOthers=others.reduce((a,k)=>a+weights[k],0);
    const nw={...weights,[dim]:newVal};
    others.forEach(k=>{nw[k]=Math.max(5,Math.round(weights[k]-diff*(weights[k]/totalOthers)));});
    const total=Object.values(nw).reduce((a,b)=>a+b,0);
    const keys=Object.keys(nw);
    nw[keys[keys.length-1]]+=100-total;
    setter(nw);
  };

  const callClaude=async(prompt)=>{
    const res=await fetch("https://api.anthropic.com/v1/messages",{
      method:"POST",
      headers:{"Content-Type":"application/json","x-api-key":cleanKey(apiKey),"anthropic-version":"2023-06-01"},
      body:JSON.stringify({model:"claude-sonnet-4-6",max_tokens:2000,messages:[{role:"user",content:prompt}]}),
    });
    if(!res.ok) throw new Error(`API ${res.status}: ${(await res.text()).slice(0,200)}`);
    const data=await res.json();
    if(data.error) throw new Error(data.error.message);
    const text=data.content?.find(b=>b.type==="text")?.text||"";
    const match=text.match(/[\[{][\s\S]*[\]}]/);
    if(!match) throw new Error("No JSON: "+text.slice(0,120));
    return JSON.parse(match[0]);
  };

  const analyseTrend=async(trend)=>{
    const prompt=`You are a senior FMCG strategy consultant for Kraft Heinz UK.
Analyse this food/consumer trend: "${trend}"
Heinz context: ambient/shelf-stable products, brand leader in condiments, sauces, ketchup, beans. UK & European manufacturing.

CRITICAL SCORING RULES:
- Score HONESTLY and DIFFERENTIATE. Scores MUST spread across 1-5 range. Roughly 20% should score 4+, 20% below 3.
- Do NOT invent statistics. Base rationale on observable, well-known facts only.
- Confidence: High = strong public evidence, Medium = directional, Low = mostly inference.

Dimensions:
- Growth (1-5): Speed of growth. 1=declining 5=explosive
- Scale (1-5): Size today. 1=very niche 5=near-universal
- Durability (1-5): Last 5-10 years? 1=fad 5=structural shift
- Heinz Relevance (1-5): Fit with Heinz brand and ambient manufacturing. 1=poor 5=natural
- Addressability (1-5): Can Heinz realistically capture value? High examples: air fryer, hot & spicy, scratch-plus. Low: clinical nutrition, gut supplements.

Reply ONLY raw JSON:
{"trend":"${trend}","summary":"2 sentences","scores":{"Growth":X,"Scale":X,"Durability":X,"Heinz Relevance":X,"Addressability":X},"rationale":{"Growth":"one sentence","Scale":"one sentence","Durability":"one sentence","Heinz Relevance":"one sentence","Addressability":"one sentence"},"confidence":"High","verdict":"Go deep"}`;
    const r=await callClaude(prompt);
    r.weighted=weightedScore(r.scores,trendWeights);
    return r;
  };

  const buildTrendHierarchy=async(scoredTrends)=>{
    const names=scoredTrends.filter(r=>!r.error).map(r=>r.trend);
    const prompt=`You are a Kraft Heinz strategy consultant.
Trends: ${names.join(", ")}
Identify root trends vs manifestations to avoid double-counting.
ROOT TREND = underlying behavioural/cultural shift. SUPPORTING = specific manifestation.
Each trend appears exactly once. Reply ONLY raw JSON array:
[{"root":"Root Trend Name","supportingTrends":["trend1","trend2"],"rationale":"one sentence"}]`;
    return await callClaude(prompt);
  };

  const generatePlatforms=async(scoredTrends,hierarchy)=>{
    const top=scoredTrends.filter(r=>!r.error).sort((a,b)=>b.weighted-a.weighted).slice(0,15);
    const hStr=hierarchy.map(h=>`${h.root}${h.supportingTrends?.length?` (supporting: ${h.supportingTrends.join(", ")})`:"(standalone)"}`).join("\n");
    const prompt=`You are a Kraft Heinz strategy consultant.
Top trends: ${top.map(t=>`${t.trend} (${t.weighted?.toFixed(2)})`).join(", ")}
Hierarchy: ${hStr}
Build 3-5 Growth Platforms anchored on ROOT trends. Each must be a genuinely distinct strategic territory.
Reply ONLY raw JSON array:
[{"platform":"Name","tagline":"one sentence","rootTrends":["root1"],"supportingTrends":["sub1"],"rationale":"2 sentences","conviction":"High","totalOpportunityPool":"Large","heinzAddressableOpportunity":"Medium","suggestedCategories":["cat1","cat2","cat3"]}]`;
    return await callClaude(prompt);
  };

  const analyseCategory=async(category,platform,supportingTrends)=>{
    const alreadyPlays=isHeinzExisting(category);
    const prompt=`You are a senior FMCG strategy consultant for Kraft Heinz UK.
Category: "${category}" | Platform: "${platform}" | Trends: ${supportingTrends.join(", ")}
Heinz already plays here: ${alreadyPlays?"YES":"NO"}
Filters: ambient, Heinz brand fit, KHC manufacturing, $25m+ over 10 years, beyond UK.

CRITICAL: Be decisive. Go Deep = avg 4+. Explore = 3-3.9. Stop = below 3. Spread scores across 1-5.

Dimensions:
- Category Attractiveness (1-5): Size and growth. 1=small/declining 5=large/growing
- Brand Stretch (1-5): Heinz credibility. 1=too far 5=natural
- Manufacturing Fit (1-5): KHC ambient production. 1=very hard 5=existing capability
- International Scalability (1-5): Beyond UK. 1=UK-only 5=global
- Whitespace (1-5): Differentiation vs incumbents. 1=crowded 5=clear gap

Reply ONLY raw JSON:
{"category":"${category}","platform":"${platform}","heinzAlreadyPlays":${alreadyPlays},"scores":{"Category Attractiveness":X,"Brand Stretch":X,"Manufacturing Fit":X,"International Scalability":X,"Whitespace":X},"rationale":{"Category Attractiveness":"one sentence","Brand Stretch":"one sentence","Manufacturing Fit":"one sentence","International Scalability":"one sentence","Whitespace":"one sentence"},"opportunity_hypothesis":"one specific Heinz product idea","logic_chain":"${supportingTrends.slice(0,3).join(" + ")} → ${platform} → ${category}","incremental_value_case":"2 sentences: genuine incremental value vs existing categories","what_data_misses":"one sentence: what traditional category analysis misses","verdict":"Go deep","verdict_rationale":"2 sentences — be decisive"}`;
    const r=await callClaude(prompt);
    r.weighted=weightedScore(r.scores,catWeights);
    return r;
  };

  const generateBlindSpots=async(allCats,allTrends)=>{
    const topTrends=allTrends.filter(r=>!r.error).sort((a,b)=>b.weighted-a.weighted).slice(0,10).map(r=>r.trend);
    const catNames=allCats.filter(r=>!r.error).map(r=>r.category);
    const prompt=`You are a Kraft Heinz strategy consultant.
Top trends: ${topTrends.join(", ")}
Categories evaluated: ${catNames.join(", ")}
What opportunities would Heinz MISS using only traditional category attractiveness analysis?
Focus on consumer behaviour, cooking occasions, and unmet needs not visible in syndicated data.
Generate 5-7 specific blind spots. Do not repeat evaluated categories.
Reply ONLY raw JSON array:
[{"opportunity":"Name","description":"2 sentences","why_data_misses":"one sentence","heinz_angle":"one sentence","product_territory":"one concrete idea","priority":"High"}]`;
    return await callClaude(prompt);
  };

  const runStage1=async()=>{
    if(!cleanKey(apiKey)){alert("Enter your Anthropic API key");return;}
    if(!selected.length){alert("Select at least one trend");return;}
    setPhase("running");setTrendResults([]);setTrendHierarchy([]);setPlatforms([]);setCatResults([]);setBlindSpots([]);setStage(1);
    setProgress({done:0,total:selected.length+2});
    const output=[];
    for(let i=0;i<selected.length;i++){
      setLoadingMsg(`Analysing: ${selected[i]}`);
      if(i>0) await new Promise(r=>setTimeout(r,1000));
      try{
        const result=await analyseTrend(selected[i]);
        output.push(result);
        setTrendResults([...output].sort((a,b)=>b.weighted-a.weighted));
      }catch(e){output.push({trend:selected[i],error:true,errorMsg:e.message});setTrendResults([...output]);}
      setProgress(p=>({...p,done:p.done+1}));
    }
    setLoadingMsg("Identifying root trends vs manifestations…");
    let hierarchy=[];
    try{hierarchy=await buildTrendHierarchy(output);setTrendHierarchy(hierarchy);}catch(e){console.error(e);}
    setProgress(p=>({...p,done:p.done+1}));
    setLoadingMsg("Clustering into Growth Platforms…");
    try{
      const ps=await generatePlatforms(output,hierarchy);
      setPlatforms(ps);
      setPlatformEdits(ps.map(p=>{
        const seeds=getSeedCategories(p.platform);
        const ai=p.suggestedCategories||[];
        return {...p,categories:[...new Set([...ai,...seeds])]};
      }));
    }catch(e){console.error(e);}
    setProgress(p=>({...p,done:p.done+1}));
    setPhase("results");setActiveTab("trends");setLoadingMsg("");
  };

  const runStage2=async()=>{
    setPhase("running");setCatResults([]);setBlindSpots([]);
    const cats=[];
    const total=platformEdits.reduce((a,p)=>a+(p.categories||[]).length,0)+1;
    setProgress({done:0,total});
    for(const platform of platformEdits){
      for(let i=0;i<(platform.categories||[]).length;i++){
        const cat=platform.categories[i];
        setLoadingMsg(`Evaluating: ${cat}`);
        if(cats.length>0) await new Promise(r=>setTimeout(r,1000));
        try{
          const result=await analyseCategory(cat,platform.platform,[...(platform.rootTrends||[]),...(platform.supportingTrends||[])]);
          cats.push(result);
          setCatResults([...cats].sort((a,b)=>b.weighted-a.weighted));
        }catch(e){
          cats.push({category:cat,platform:platform.platform,error:true,errorMsg:e.message});
          setCatResults([...cats]);
        }
        setProgress(p=>({...p,done:p.done+1}));
      }
    }
    setLoadingMsg("Identifying blind spots…");
    try{const bs=await generateBlindSpots(cats,trendResults);setBlindSpots(bs);}catch(e){console.error(e);}
    setProgress(p=>({...p,done:p.done+1}));
    setPhase("results");setStage(2);setActiveTab("categories");setLoadingMsg("");
  };

  const exportCSV=()=>{
    const tRows=[["Rank","Trend","Weighted Score","Growth","Scale","Durability","Heinz Relevance","Addressability","Confidence","Verdict","Summary","Notes"]];
    trendResults.filter(r=>!r.error).forEach((r,i)=>{
      tRows.push([i+1,`"${r.trend}"`,r.weighted?.toFixed(2),r.scores?.Growth,r.scores?.Scale,r.scores?.Durability,r.scores?.["Heinz Relevance"],r.scores?.Addressability,r.confidence||"",`"${r.verdict||""}"`,`"${(r.summary||"").replace(/"/g,"'")}"`,`"${(notes[r.trend]||"").replace(/"/g,"'")}"`]);
    });
    const cRows=[["Rank","Category","Platform","Weighted Score","Cat Attractiveness","Brand Stretch","Mfg Fit","Int Scalability","Whitespace","Heinz Existing","Verdict","Opportunity","Logic Chain","Incremental Value","What Data Misses","Notes"]];
    catResults.filter(r=>!r.error).forEach((r,i)=>{
      const key=`cat_${r.category}`;
      cRows.push([i+1,`"${r.category}"`,`"${r.platform}"`,r.weighted?.toFixed(2),r.scores?.["Category Attractiveness"],r.scores?.["Brand Stretch"],r.scores?.["Manufacturing Fit"],r.scores?.["International Scalability"],r.scores?.Whitespace,r.heinzAlreadyPlays?"YES":"NO",`"${r.verdict||""}"`,`"${(r.opportunity_hypothesis||"").replace(/"/g,"'")}"`,`"${(r.logic_chain||"").replace(/"/g,"'")}"`,`"${(r.incremental_value_case||"").replace(/"/g,"'")}"`,`"${(r.what_data_misses||"").replace(/"/g,"'")}"`,`"${(notes[key]||"").replace(/"/g,"'")}"`]);
    });
    const csv="TRENDS\n"+tRows.map(r=>r.join(",")).join("\n")+"\n\nCATEGORY OPPORTUNITIES\n"+cRows.map(r=>r.join(",")).join("\n");
    const a=document.createElement("a");a.href=URL.createObjectURL(new Blob([csv],{type:"text/csv"}));a.download="heinz-expansion-analysis.csv";a.click();
  };

  const exportPPTXData=()=>{
    const sTrends=trendResults.filter(r=>!r.error);
    const sCats=catResults.filter(r=>!r.error).sort((a,b)=>b.weighted-a.weighted);
    const goDeep=sCats.filter(r=>r.verdict==="Go deep");
    const explore=sCats.filter(r=>r.verdict==="Explore further");
    const stop=sCats.filter(r=>r.verdict!=="Go deep"&&r.verdict!=="Explore further");
    const topTrends=sTrends.slice(0,6);
    const data={
      title:"Kraft Heinz UK — Category Expansion Strategy",
      date:new Date().toLocaleDateString("en-GB",{day:"numeric",month:"long",year:"numeric"}),
      presentationContext:{totalTrends:sTrends.length,totalPlatforms:platforms.length,goDeepCount:goDeep.length,exploreCount:explore.length,stopCount:stop.length},
      slides:[
        {type:"title",title:"Kraft Heinz UK\nCategory Expansion Strategy",subtitle:"Trend Analysis · Growth Platforms · Opportunities",date:new Date().toLocaleDateString("en-GB",{day:"numeric",month:"long",year:"numeric"})},
        {type:"opportunity_question",title:"The Opportunity Question",question:"Where should Heinz invest for growth beyond its current core?",context:"This is not about ketchup. It is about what comes next.",threeActions:["Conclude on current live ideas — go, develop or kill","Identify the highest-conviction new category opportunities","Align on investment priorities vs. existing category reinvestment"]},
        {type:"consumer_trends",title:"Where Consumers Are Heading",subtitle:"Top trends scored on Growth, Scale, Durability, Heinz Relevance and Addressability",trends:topTrends.map(r=>({name:r.trend,score:r.weighted?.toFixed(1),confidence:r.confidence,addressability:r.scores?.Addressability,summary:r.summary,verdict:r.verdict})),keyInsight:"These trends are durable, addressable and create genuine commercial opportunity for Heinz in ambient grocery."},
        {type:"trend_hierarchy",title:"Root Trends vs. Manifestations",subtitle:"Platforms anchored on root trends to avoid double-counting",clusters:trendHierarchy},
        {type:"growth_platforms",title:"From Trends to Growth Platforms",subtitle:"Where the trends aggregate into strategic territories for Heinz",platforms:platforms.map(p=>({name:p.platform,tagline:p.tagline,rootTrends:p.rootTrends||[],supportingTrends:p.supportingTrends||[],rationale:p.rationale,totalPool:p.totalOpportunityPool,heinzAddressable:p.heinzAddressableOpportunity,conviction:p.conviction,topCategories:sCats.filter(r=>r.platform===p.platform).slice(0,3).map(r=>r.category)}))},
        ...platforms.map(p=>({type:"platform_categories",title:p.platform,tagline:p.tagline,totalPool:p.totalOpportunityPool,heinzAddressable:p.heinzAddressableOpportunity,logicChainIntro:`${(p.rootTrends||[]).join(" + ")} → ${p.platform}`,categories:sCats.filter(r=>r.platform===p.platform).map(r=>({name:r.category,score:r.weighted?.toFixed(1),verdict:r.verdict,hypothesis:r.opportunity_hypothesis,logicChain:r.logic_chain,isNew:!r.heinzAlreadyPlays,incrementalCase:r.incremental_value_case,whatDataMisses:r.what_data_misses,scores:r.scores,notes:notes[`cat_${r.category}`]||""}))})),
        {type:"blind_spots",title:"What Category Data Would Miss",subtitle:"Opportunities from behaviour and occasion — not visible in syndicated data",blindSpots},
        {type:"go_develop_kill",title:"Go · Develop · Kill",subtitle:"Applied consistently across all evaluated opportunities",framework:{go:{label:"Go",description:"Strong conviction. Clear right to win. Proceed to business case.",color:"green"},develop:{label:"Develop Further",description:"Interesting but gaps remain. Requires validation before commitment.",color:"amber"},kill:{label:"Kill",description:"Poor fit, insufficient whitespace, or category too small.",color:"red"}},goDeep:goDeep.map(r=>({category:r.category,platform:r.platform,score:r.weighted?.toFixed(1),hypothesis:r.opportunity_hypothesis,logicChain:r.logic_chain,incrementalCase:r.incremental_value_case,isNew:!r.heinzAlreadyPlays,notes:notes[`cat_${r.category}`]||""})),explore:explore.map(r=>({category:r.category,platform:r.platform,score:r.weighted?.toFixed(1),rationale:r.verdict_rationale,whatIsNeeded:r.what_data_misses})),stop:stop.map(r=>({category:r.category,platform:r.platform,score:r.weighted?.toFixed(1),rationale:r.verdict_rationale}))},
        {type:"investment_question",title:"The Investment Question",subtitle:"Category expansion vs. reinvestment in existing categories",existingCategories:["Ketchup","Mayonnaise","Pasta sauces","Foodservice"],expansionCase:{upside:"New revenue with $25m+ potential per category over 10 years",risk:"18–24 months to market, upfront investment, unproven at scale",timeframe:"Limited 3-year contribution — primarily a 5–10 year play"},existingCase:{upside:"Faster return on proven categories with established distribution",risk:"Diminishing returns on mature categories, no new growth vectors",timeframe:"Stronger 3-year contribution but limited long-term upside"},recommendation:"A portfolio approach — prioritise 1–2 expansion categories with highest conviction while maintaining core investment."},
        {type:"three_actions",title:"Three Actions",actions:[{number:"01",title:"Conclude on current ideas",description:"Apply Go / Develop / Kill to gravy and pot noodle concepts. Commission missing data where verdict is unclear."},{number:"02",title:"Validate top expansion opportunities",description:`Commission consumer research and Circana/Mintel data pull on top ${goDeep.length+explore.length} category opportunities.`},{number:"03",title:"Align on investment priorities",description:"Model incremental return of top 2–3 opportunities vs. existing category reinvestment. Bring recommendation to next planning cycle."}]},
      ],
    };
    const a=document.createElement("a");a.href=URL.createObjectURL(new Blob([JSON.stringify(data,null,2)],{type:"application/json"}));a.download="heinz-pptx-data.json";a.click();
  };

  const sTrends=trendResults.filter(r=>!r.error);
  const sCats=catResults.filter(r=>!r.error).sort((a,b)=>b.weighted-a.weighted);
  const filteredCats=catFilter?sCats.filter(r=>r.category.toLowerCase().includes(catFilter.toLowerCase())||r.platform.toLowerCase().includes(catFilter.toLowerCase())):sCats;
  const goDeep=sCats.filter(r=>r.verdict==="Go deep");
  const explore=sCats.filter(r=>r.verdict==="Explore further");
  const stopItems=sCats.filter(r=>r.verdict!=="Go deep"&&r.verdict!=="Explore further");
  const sizeColor=(s)=>s==="Very Large"?H.green:s==="Large"?"#2563eb":s==="Medium"?H.amber:H.muted;

  const tabs=[
    {key:"trends",label:"Trends",count:sTrends.length},
    {key:"hierarchy",label:"Hierarchy",count:trendHierarchy.length},
    {key:"platforms",label:"Platforms",count:platforms.length},
    {key:"stage2setup",label:"Stage 2 Setup",count:null,disabled:!platforms.length},
    {key:"categories",label:"Categories",count:sCats.length,disabled:stage<2},
    {key:"charts",label:"2×2 Charts",count:null,disabled:stage<2},
    {key:"blindspots",label:"Blind Spots",count:blindSpots.length,disabled:stage<2},
    {key:"recommendations",label:"Recommendations",count:goDeep.length,disabled:stage<2},
  ];

  const cardStyle={background:H.white,border:`1px solid ${H.border}`,borderRadius:12,marginBottom:10,overflow:"hidden",boxShadow:"0 1px 3px rgba(0,0,0,0.05)"};
  const headerStyle={padding:"14px 18px",cursor:"pointer",display:"flex",alignItems:"center",gap:12,flexWrap:"wrap"};

  return (
    <div style={{minHeight:"100vh",background:H.offwhite,color:H.text,fontFamily:"-apple-system,'Segoe UI',sans-serif"}}>

      {/* Header */}
      <div style={{background:H.navy,padding:"0 28px",display:"flex",alignItems:"center",justifyContent:"space-between",flexWrap:"wrap",gap:8,borderBottom:`3px solid ${H.red}`}}>
        <div style={{display:"flex",alignItems:"center",gap:16,padding:"12px 0"}}>
          <div style={{display:"flex",alignItems:"center",gap:0}}>
            <div style={{background:H.white,borderRadius:6,padding:"4px 10px",display:"flex",alignItems:"center",justifyContent:"center"}}>
              <img src={HEINZ_LOGO} alt="Heinz" style={{height:28,display:"block"}}/>
            </div>
          </div>
          <div style={{width:1,height:32,background:"rgba(255,255,255,0.2)"}}/>
          <div>
            <div style={{fontSize:9,letterSpacing:"0.18em",color:"rgba(255,255,255,0.5)",textTransform:"uppercase",marginBottom:1}}>UK · Category Expansion</div>
            <div style={{fontSize:15,fontWeight:700,color:H.white,fontFamily:"Georgia,serif",letterSpacing:"0.01em"}}>Growth Opportunity Engine</div>
          </div>
        </div>
        {phase==="results"&&(
          <div style={{display:"flex",gap:6,flexWrap:"wrap",padding:"8px 0"}}>
            {stage===1&&platforms.length>0&&<button onClick={()=>setActiveTab("stage2setup")} style={{background:H.red,border:"none",color:H.white,padding:"7px 14px",borderRadius:6,cursor:"pointer",fontSize:12,fontWeight:700}}>Configure Stage 2 →</button>}
            {stage>=1&&<button onClick={exportCSV} style={{background:"rgba(255,255,255,0.1)",border:"1px solid rgba(255,255,255,0.2)",color:H.white,padding:"7px 12px",borderRadius:6,cursor:"pointer",fontSize:11}}>⬇ CSV</button>}
            {stage>=2&&<button onClick={()=>{}} style={{background:"rgba(255,255,255,0.1)",border:"1px solid rgba(255,255,255,0.2)",color:H.white,padding:"7px 12px",borderRadius:6,cursor:"pointer",fontSize:11}} onClick={exportPPTXData}>⬇ PPTX Data</button>}
            <button onClick={()=>{setPhase("input");setTrendResults([]);setPlatforms([]);setCatResults([]);setBlindSpots([]);setTrendHierarchy([]);setStage(0);}} style={{background:"transparent",border:"1px solid rgba(255,255,255,0.2)",color:"rgba(255,255,255,0.6)",padding:"7px 12px",borderRadius:6,cursor:"pointer",fontSize:11}}>← Reset</button>
          </div>
        )}
      </div>

      <div style={{maxWidth:980,margin:"0 auto",padding:"0 20px 60px"}}>

        {/* INPUT */}
        {phase==="input"&&(
          <div style={{paddingTop:24}}>
            {/* API Key */}
            <div style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:12,padding:"16px 20px",marginBottom:16,boxShadow:"0 1px 3px rgba(0,0,0,0.05)"}}>
              <div style={{fontSize:11,textTransform:"uppercase",letterSpacing:"0.1em",color:H.muted,marginBottom:8}}>Anthropic API Key</div>
              <div style={{display:"flex",gap:8}}>
                <input type={showKey?"text":"password"} value={apiKey} onChange={e=>setApiKey(e.target.value)} placeholder="sk-ant-..." style={{flex:1,background:H.offwhite,border:`1px solid ${H.border}`,borderRadius:7,padding:"9px 14px",color:H.text,fontSize:13,outline:"none"}}/>
                <button onClick={()=>setShowKey(s=>!s)} style={{background:H.light,border:`1px solid ${H.border}`,color:H.muted,padding:"9px 14px",borderRadius:7,cursor:"pointer",fontSize:12}}>{showKey?"Hide":"Show"}</button>
              </div>
            </div>

            {/* Methodology */}
            <div style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:12,padding:"14px 20px",marginBottom:16,boxShadow:"0 1px 3px rgba(0,0,0,0.05)"}}>
              <div style={{fontWeight:700,fontSize:13,color:H.navy,fontFamily:"Georgia,serif",marginBottom:8}}>Two-stage methodology</div>
              <div style={{display:"flex",gap:16,flexWrap:"wrap"}}>
                <div style={{flex:1,minWidth:200}}>
                  <div style={{fontSize:12,fontWeight:600,color:H.red,marginBottom:3}}>Stage 1</div>
                  <div style={{fontSize:12,color:H.muted,lineHeight:1.6}}>Score and rank trends → identify root vs. manifestation → cluster into Growth Platforms</div>
                </div>
                <div style={{flex:1,minWidth:200}}>
                  <div style={{fontSize:12,fontWeight:600,color:H.navy,marginBottom:3}}>Stage 2</div>
                  <div style={{fontSize:12,color:H.muted,lineHeight:1.6}}>Review and edit categories → AI evaluates each one → generates blind spots beyond category data</div>
                </div>
              </div>
            </div>

            {/* Weights */}
            <button onClick={()=>setShowWeights(s=>!s)} style={{background:H.white,border:`1px solid ${H.border}`,color:H.muted,padding:"8px 14px",borderRadius:8,cursor:"pointer",fontSize:12,marginBottom:14,boxShadow:"0 1px 3px rgba(0,0,0,0.04)"}}>
              {showWeights?"▲ Hide":"▼ Edit"} scoring weights
            </button>
            {showWeights&&(
              <div style={{marginBottom:14}}>
                <WeightEditor label="Stage 1 — Trend Weights" weights={trendWeights} setWeights={setTrendWeights} dims={TREND_DIMS} adjustWeight={adjustWeight}/>
                <WeightEditor label="Stage 2 — Category Weights" weights={catWeights} setWeights={setCatWeights} dims={CAT_DIMS} adjustWeight={adjustWeight}/>
              </div>
            )}

            {/* Trend selector */}
            <div style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:12,padding:"16px 20px",marginBottom:16,boxShadow:"0 1px 3px rgba(0,0,0,0.05)"}}>
              <div style={{display:"flex",alignItems:"center",justifyContent:"space-between",marginBottom:14,flexWrap:"wrap",gap:8}}>
                <div style={{fontWeight:700,fontSize:13,color:H.navy,fontFamily:"Georgia,serif"}}>Select Trends <span style={{fontWeight:400,color:H.muted,fontFamily:"sans-serif"}}>({selected.length} of {trends.length} selected · recommend 15–20)</span></div>
                <div style={{display:"flex",gap:12}}>
                  <span onClick={()=>setSelected([...trends])} style={{fontSize:12,color:H.red,cursor:"pointer",fontWeight:600}}>Select all</span>
                  <span onClick={()=>setSelected([])} style={{fontSize:12,color:H.muted,cursor:"pointer"}}>Clear</span>
                </div>
              </div>
              <div style={{display:"flex",flexWrap:"wrap",gap:7,marginBottom:14}}>
                {trends.map(t=>{
                  const active=selected.includes(t);
                  return (
                    <div key={t} style={{display:"flex",alignItems:"center"}}>
                      <div onClick={()=>toggle(t)} style={{background:active?H.red:H.offwhite,border:`1px solid ${active?H.red:H.border}`,borderRadius:"16px 0 0 16px",padding:"5px 11px 5px 13px",fontSize:12,cursor:"pointer",color:active?H.white:H.muted,transition:"all 0.15s",fontWeight:active?600:400}}>{t}</div>
                      <div onClick={()=>removeTrend(t)} style={{background:active?H.red:H.offwhite,border:`1px solid ${active?H.red:H.border}`,borderLeft:"none",borderRadius:"0 16px 16px 0",padding:"5px 9px",fontSize:13,cursor:"pointer",color:active?"rgba(255,255,255,0.7)":H.border,transition:"all 0.15s"}}>×</div>
                    </div>
                  );
                })}
              </div>
              <div style={{display:"flex",gap:8}}>
                <input value={newTrend} onChange={e=>setNewTrend(e.target.value)} onKeyDown={e=>e.key==="Enter"&&addTrend()} placeholder="Add a trend…" style={{flex:1,background:H.offwhite,border:`1px solid ${H.border}`,borderRadius:8,padding:"8px 12px",color:H.text,fontSize:12,outline:"none"}}/>
                <button onClick={addTrend} style={{background:H.navy,border:"none",color:H.white,padding:"8px 16px",borderRadius:8,cursor:"pointer",fontSize:12,fontWeight:600}}>Add</button>
              </div>
            </div>

            <button onClick={runStage1} disabled={!selected.length||!cleanKey(apiKey)} style={{background:selected.length&&cleanKey(apiKey)?H.red:"#ccc",border:"none",borderRadius:8,padding:"13px 28px",color:H.white,fontSize:14,fontWeight:700,cursor:selected.length&&cleanKey(apiKey)?"pointer":"default",boxShadow:selected.length&&cleanKey(apiKey)?"0 2px 8px rgba(200,16,46,0.3)":"none"}}>
              Run Stage 1 — Analyse {selected.length} trend{selected.length!==1?"s":""}
            </button>
          </div>
        )}

        {/* RUNNING */}
        {phase==="running"&&(
          <div style={{paddingTop:28}}>
            <div style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:12,padding:"20px 24px",marginBottom:20,boxShadow:"0 1px 4px rgba(0,0,0,0.06)"}}>
              <div style={{display:"flex",alignItems:"center",gap:14,marginBottom:14}}>
                <div style={{width:18,height:18,border:`2px solid ${H.light}`,borderTop:`2px solid ${H.red}`,borderRadius:"50%",animation:"spin 0.8s linear infinite",flexShrink:0}}/>
                <div style={{flex:1}}>
                  <div style={{fontSize:11,color:H.muted,marginBottom:2}}>Processing…</div>
                  <div style={{fontSize:14,color:H.text,fontWeight:600}}>{loadingMsg}</div>
                </div>
                <div style={{fontSize:12,color:H.muted}}>{progress.done}/{progress.total}</div>
              </div>
              <div style={{background:H.light,borderRadius:4,height:6,overflow:"hidden"}}>
                <div style={{width:`${progress.total?(progress.done/progress.total)*100:0}%`,height:"100%",background:H.red,borderRadius:4,transition:"width 0.4s"}}/>
              </div>
            </div>
            {trendResults.filter(r=>!r.error).map((r)=>(
              <div key={r.trend} style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:8,padding:"10px 16px",marginBottom:6,display:"flex",alignItems:"center",gap:12,boxShadow:"0 1px 2px rgba(0,0,0,0.04)"}}>
                <span style={{color:scoreColor(r.weighted),fontWeight:700,fontSize:14,minWidth:30}}>{r.weighted?.toFixed(1)}</span>
                <span style={{fontSize:13,color:H.text,flex:1,fontWeight:500}}>{r.trend}</span>
                <span style={{fontSize:11,color:r.confidence==="High"?H.green:r.confidence==="Medium"?H.amber:H.muted,fontWeight:600}}>{r.confidence}</span>
                <span style={{fontSize:11,color:H.muted}}>Addr: {r.scores?.Addressability}</span>
                <span style={{fontSize:11,color:verdictColor(r.verdict),fontWeight:600}}>{r.verdict}</span>
              </div>
            ))}
          </div>
        )}

        {/* RESULTS */}
        {phase==="results"&&(
          <div style={{paddingTop:18}}>
            {/* Stage badges */}
            <div style={{display:"flex",gap:6,marginBottom:14,alignItems:"center"}}>
              <span style={{background:H.greenBg,color:H.green,border:`1px solid ${H.green}44`,borderRadius:6,padding:"3px 10px",fontSize:11,fontWeight:600}}>Stage 1 ✓</span>
              {stage>=2&&<span style={{background:H.greenBg,color:H.green,border:`1px solid ${H.green}44`,borderRadius:6,padding:"3px 10px",fontSize:11,fontWeight:600}}>Stage 2 ✓</span>}
              {stage<2&&<span style={{background:H.light,color:H.muted,borderRadius:6,padding:"3px 10px",fontSize:11}}>Stage 2 pending</span>}
            </div>

            {/* Sticky tabs */}
            <div style={{position:"sticky",top:0,zIndex:20,background:H.offwhite,borderBottom:`2px solid ${H.border}`,marginBottom:16,paddingTop:8}}>
              <div style={{display:"flex",gap:0,flexWrap:"nowrap",overflowX:"auto"}}>
                {tabs.map(tab=>{
                  const isActive=activeTab===tab.key;
                  const disabled=tab.disabled;
                  return (
                    <button key={tab.key} onClick={()=>!disabled&&setActiveTab(tab.key)} style={{background:"transparent",border:"none",borderBottom:isActive?`3px solid ${H.red}`:"3px solid transparent",color:disabled?H.light:isActive?H.red:H.muted,padding:"8px 14px",cursor:disabled?"default":"pointer",fontSize:12,fontWeight:isActive?700:500,marginBottom:-2,display:"flex",alignItems:"center",gap:5,whiteSpace:"nowrap",transition:"color 0.15s"}}>
                      {tab.label}
                      {tab.count>0&&<span style={{background:isActive?H.red:H.light,color:isActive?H.white:H.muted,borderRadius:10,padding:"1px 6px",fontSize:10}}>{tab.count}</span>}
                    </button>
                  );
                })}
              </div>
            </div>

            {/* TRENDS TAB */}
            {activeTab==="trends"&&(
              <div>
                <div style={{display:"flex",justifyContent:"flex-end",marginBottom:12}}>
                  <button onClick={()=>setExpandAll(s=>!s)} style={{background:H.white,border:`1px solid ${H.border}`,color:H.muted,padding:"6px 12px",borderRadius:7,cursor:"pointer",fontSize:11}}>
                    {expandAll?"Collapse all":"Expand all"}
                  </button>
                </div>
                {sTrends.map((r,idx)=>{
                  const isExp=expandAll||expandedKey===`t-${idx}`;
                  return (
                    <div key={r.trend} style={cardStyle}>
                      <div onClick={()=>!expandAll&&setExpandedKey(isExp?null:`t-${idx}`)} style={headerStyle}>
                        <div style={{width:40,height:40,borderRadius:8,background:scoreColor(r.weighted)+"15",border:`2px solid ${scoreColor(r.weighted)}`,display:"flex",alignItems:"center",justifyContent:"center",fontWeight:800,fontSize:14,color:scoreColor(r.weighted),flexShrink:0}}>{r.weighted?.toFixed(1)}</div>
                        <div style={{flex:1,minWidth:140}}>
                          <div style={{fontWeight:700,fontSize:14,color:H.text,marginBottom:2}}>{r.trend}</div>
                          <div style={{fontSize:12,color:H.muted}}>{r.summary?.slice(0,90)}…</div>
                        </div>
                        <div style={{display:"flex",gap:7,alignItems:"center",flexShrink:0,flexWrap:"wrap"}}>
                          <ConfBadge conf={r.confidence}/>
                          <span style={{fontSize:11,color:H.muted}}>Addr: <strong style={{color:scoreColor(r.scores?.Addressability)}}>{r.scores?.Addressability}</strong></span>
                          <Badge color={verdictColor(r.verdict)}>{r.verdict}</Badge>
                          {!expandAll&&<span style={{color:H.muted,fontSize:13}}>{isExp?"↑":"↓"}</span>}
                        </div>
                      </div>
                      {isExp&&(
                        <div style={{borderTop:`1px solid ${H.light}`,padding:"16px 18px 20px",background:H.offwhite}}>
                          <p style={{fontSize:13,color:H.muted,lineHeight:1.7,marginBottom:16}}>{r.summary}</p>
                          {TREND_DIMS.map(d=>(
                            <div key={d} style={{marginBottom:10}}>
                              <div style={{display:"flex",justifyContent:"space-between",marginBottom:4}}>
                                <span style={{fontSize:12,color:d==="Addressability"?H.red:H.text,fontWeight:d==="Addressability"?700:500}}>{d} <span style={{color:H.subtle,fontWeight:400}}>({trendWeights[d]}%)</span></span>
                                <span style={{fontSize:11,color:H.muted,fontStyle:"italic",maxWidth:"55%",textAlign:"right"}}>{r.rationale?.[d]}</span>
                              </div>
                              <ScoreBar score={r.scores?.[d]||0} weight={trendWeights[d]}/>
                              <div style={{fontSize:10,color:H.subtle,marginTop:2}}>Validate: {VALIDATION[d]}</div>
                            </div>
                          ))}
                          {/* Notes */}
                          <div style={{marginTop:14}}>
                            <div style={{fontSize:11,color:H.muted,marginBottom:4}}>Notes</div>
                            <textarea value={notes[r.trend]||""} onChange={e=>setNotes(n=>({...n,[r.trend]:e.target.value}))} placeholder="Add your notes here…" style={{width:"100%",background:H.white,border:`1px solid ${H.border}`,borderRadius:7,padding:"8px 10px",color:H.text,fontSize:12,outline:"none",resize:"vertical",minHeight:52,boxSizing:"border-box"}}/>
                          </div>
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            )}

            {/* HIERARCHY TAB */}
            {activeTab==="hierarchy"&&(
              <div>
                <p style={{fontSize:13,color:H.muted,lineHeight:1.6,marginBottom:16}}>Root trends are the underlying shifts. Supporting trends are specific manifestations. Growth platforms are anchored on root trends to avoid double-counting related sub-trends.</p>
                {trendHierarchy.map((h,i)=>(
                  <div key={i} style={cardStyle}>
                    <div style={{padding:"14px 18px"}}>
                      <div style={{fontWeight:700,fontSize:14,color:H.navy,fontFamily:"Georgia,serif",marginBottom:8}}>● {h.root}</div>
                      {(h.supportingTrends||[]).map((t,ti)=>(
                        <div key={ti} style={{fontSize:13,color:H.muted,paddingLeft:16,marginBottom:4,display:"flex",alignItems:"center",gap:6}}>
                          <span style={{color:H.light}}>↳</span> {t}
                        </div>
                      ))}
                      {!h.supportingTrends?.length&&<div style={{fontSize:12,color:H.subtle,paddingLeft:16,fontStyle:"italic"}}>Standalone root trend</div>}
                      <div style={{fontSize:12,color:H.subtle,marginTop:8,fontStyle:"italic",paddingLeft:16}}>{h.rationale}</div>
                    </div>
                  </div>
                ))}
              </div>
            )}

            {/* PLATFORMS TAB */}
            {activeTab==="platforms"&&platforms.map((p,i)=>(
              <div key={i} style={cardStyle}>
                <div style={{padding:"16px 20px"}}>
                  <div style={{display:"flex",justifyContent:"space-between",marginBottom:10,gap:8,flexWrap:"wrap"}}>
                    <div>
                      <div style={{fontWeight:800,fontSize:16,color:H.navy,fontFamily:"Georgia,serif",marginBottom:3}}>{p.platform}</div>
                      <div style={{fontSize:13,color:H.muted,fontStyle:"italic"}}>{p.tagline}</div>
                    </div>
                    <span style={{background:H.greenBg,color:H.green,border:`1px solid ${H.green}44`,borderRadius:6,padding:"4px 12px",fontSize:12,fontWeight:600,flexShrink:0,alignSelf:"flex-start"}}>{p.conviction}</span>
                  </div>
                  <div style={{display:"flex",flexWrap:"wrap",gap:6,marginBottom:12}}>
                    {(p.rootTrends||[]).map((t,ti)=><span key={ti} style={{background:H.red+"15",color:H.red,border:`1px solid ${H.red}33`,borderRadius:20,padding:"3px 11px",fontSize:12,fontWeight:600}}>● {t}</span>)}
                    {(p.supportingTrends||[]).map((t,ti)=><span key={ti} style={{background:H.light,color:H.muted,borderRadius:20,padding:"3px 11px",fontSize:12}}>↳ {t}</span>)}
                  </div>
                  <div style={{fontSize:13,color:H.muted,lineHeight:1.6,marginBottom:14}}>{p.rationale}</div>
                  <div style={{display:"flex",gap:10}}>
                    {[["Total Pool",p.totalOpportunityPool],["Heinz Addressable",p.heinzAddressableOpportunity]].map(([label,val])=>(
                      <div key={label} style={{background:H.offwhite,border:`1px solid ${H.border}`,borderRadius:8,padding:"8px 14px"}}>
                        <div style={{fontSize:10,color:H.subtle,marginBottom:2,textTransform:"uppercase",letterSpacing:"0.06em"}}>{label}</div>
                        <div style={{fontSize:13,fontWeight:700,color:sizeColor(val)}}>{val||"–"}</div>
                      </div>
                    ))}
                  </div>
                </div>
              </div>
            ))}

            {/* STAGE 2 SETUP */}
            {activeTab==="stage2setup"&&(
              <div>
                <div style={{background:"#FFF9F0",border:`1px solid ${H.amber}44`,borderRadius:12,padding:"14px 18px",marginBottom:16,fontSize:13,color:H.text,lineHeight:1.6}}>
                  <strong style={{color:H.amber}}>Review & edit before running Stage 2.</strong> Categories have been pre-seeded from strategic hypotheses + AI suggestions. Add your own (e.g. Marinades, Pot noodle), remove irrelevant ones, then hit Run.
                </div>
                <button onClick={()=>setShowWeights(s=>!s)} style={{background:H.white,border:`1px solid ${H.border}`,color:H.muted,padding:"7px 14px",borderRadius:8,cursor:"pointer",fontSize:12,marginBottom:14}}>
                  {showWeights?"▲ Hide":"▼ Edit"} category scoring weights
                </button>
                {showWeights&&<WeightEditor label="Category Scoring Weights" weights={catWeights} setWeights={setCatWeights} dims={CAT_DIMS} adjustWeight={adjustWeight}/>}
                {platformEdits.map((p,pi)=>(
                  <div key={pi} style={cardStyle}>
                    <div style={{padding:"14px 18px"}}>
                      <div style={{fontWeight:700,fontSize:14,color:H.navy,fontFamily:"Georgia,serif",marginBottom:6}}>{p.platform}</div>
                      <div style={{display:"flex",flexWrap:"wrap",gap:5,marginBottom:12}}>
                        {(p.rootTrends||[]).map((t,ti)=><span key={ti} style={{background:H.red+"15",color:H.red,borderRadius:20,padding:"2px 10px",fontSize:11,fontWeight:600}}>● {t}</span>)}
                        {(p.supportingTrends||[]).map((t,ti)=><span key={ti} style={{background:H.light,color:H.muted,borderRadius:20,padding:"2px 10px",fontSize:11}}>↳ {t}</span>)}
                      </div>
                      <div style={{fontSize:11,textTransform:"uppercase",letterSpacing:"0.08em",color:H.muted,marginBottom:8}}>Categories to evaluate</div>
                      <div style={{display:"flex",flexWrap:"wrap",gap:7,marginBottom:10}}>
                        {(p.categories||[]).map((cat,ci)=>{
                          const existing=isHeinzExisting(cat);
                          return (
                            <div key={ci} style={{display:"flex",alignItems:"center",background:existing?"#FFF9F0":H.offwhite,border:`1px solid ${existing?H.amber+"44":H.border}`,borderRadius:14,overflow:"hidden"}}>
                              <span style={{padding:"5px 10px 5px 13px",fontSize:12,color:existing?H.amber:H.text,fontWeight:existing?600:400}}>{cat}{existing?" ★":""}</span>
                              <span onClick={()=>setPlatformEdits(prev=>{const n=[...prev];n[pi]={...n[pi],categories:n[pi].categories.filter((_,i)=>i!==ci)};return n;})} style={{padding:"5px 9px",cursor:"pointer",color:H.subtle,fontSize:14}}>×</span>
                            </div>
                          );
                        })}
                      </div>
                      <div style={{fontSize:10,color:H.subtle,marginBottom:10}}>★ = overlaps with existing Heinz products</div>
                      <div style={{display:"flex",gap:8}}>
                        <input value={newCatInputs[pi]||""} onChange={e=>setNewCatInputs(prev=>({...prev,[pi]:e.target.value}))} onKeyDown={e=>{if(e.key==="Enter"&&newCatInputs[pi]?.trim()){setPlatformEdits(prev=>{const n=[...prev];n[pi]={...n[pi],categories:[...n[pi].categories,newCatInputs[pi].trim()]};return n;});setNewCatInputs(prev=>({...prev,[pi]:""}));}}} placeholder="Add category… (e.g. Marinades)" style={{flex:1,background:H.offwhite,border:`1px solid ${H.border}`,borderRadius:7,padding:"7px 12px",color:H.text,fontSize:12,outline:"none"}}/>
                        <button onClick={()=>{if(newCatInputs[pi]?.trim()){setPlatformEdits(prev=>{const n=[...prev];n[pi]={...n[pi],categories:[...n[pi].categories,newCatInputs[pi].trim()]};return n;});setNewCatInputs(prev=>({...prev,[pi]:""}));}}} style={{background:H.navy,border:"none",color:H.white,padding:"7px 14px",borderRadius:7,cursor:"pointer",fontSize:12,fontWeight:600}}>Add</button>
                      </div>
                    </div>
                  </div>
                ))}
                <div style={{fontSize:13,color:H.muted,margin:"12px 0"}}>
                  Total: <strong style={{color:H.text}}>{platformEdits.reduce((a,p)=>a+(p.categories||[]).length,0)}</strong> categories · ~{Math.ceil(platformEdits.reduce((a,p)=>a+(p.categories||[]).length,0)*1.5/60)} min
                </div>
                <button onClick={runStage2} style={{background:H.red,border:"none",borderRadius:8,padding:"12px 24px",color:H.white,fontSize:14,fontWeight:700,cursor:"pointer",boxShadow:"0 2px 8px rgba(200,16,46,0.3)"}}>Run Stage 2</button>
              </div>
            )}

            {/* CATEGORIES TAB */}
            {activeTab==="categories"&&(
              <div>
                <div style={{display:"flex",gap:10,alignItems:"center",marginBottom:14,flexWrap:"wrap"}}>
                  <input value={catFilter} onChange={e=>setCatFilter(e.target.value)} placeholder="Filter by category or platform…" style={{flex:1,minWidth:180,background:H.white,border:`1px solid ${H.border}`,borderRadius:8,padding:"8px 12px",color:H.text,fontSize:12,outline:"none"}}/>
                  {catFilter&&<button onClick={()=>setCatFilter("")} style={{background:H.light,border:`1px solid ${H.border}`,color:H.muted,padding:"8px 12px",borderRadius:8,cursor:"pointer",fontSize:12}}>Clear</button>}
                  <button onClick={()=>setExpandAll(s=>!s)} style={{background:H.white,border:`1px solid ${H.border}`,color:H.muted,padding:"8px 12px",borderRadius:8,cursor:"pointer",fontSize:12}}>
                    {expandAll?"Collapse all":"Expand all"}
                  </button>
                  <div style={{fontSize:12,color:H.muted}}>{filteredCats.length} of {sCats.length}</div>
                </div>
                {filteredCats.map((r,idx)=>{
                  const isExp=expandAll||expandedKey===`c-${idx}`;
                  const noteKey=`cat_${r.category}`;
                  return (
                    <div key={`${r.category}-${idx}`} style={cardStyle}>
                      <div onClick={()=>!expandAll&&setExpandedKey(isExp?null:`c-${idx}`)} style={headerStyle}>
                        <div style={{width:40,height:40,borderRadius:8,background:scoreColor(r.weighted)+"15",border:`2px solid ${scoreColor(r.weighted)}`,display:"flex",alignItems:"center",justifyContent:"center",fontWeight:800,fontSize:14,color:scoreColor(r.weighted),flexShrink:0}}>{r.weighted?.toFixed(1)}</div>
                        <div style={{flex:1,minWidth:140}}>
                          <div style={{display:"flex",alignItems:"center",gap:7,flexWrap:"wrap",marginBottom:2}}>
                            <span style={{fontWeight:700,fontSize:14,color:H.text}}>{r.category}</span>
                            {r.heinzAlreadyPlays?<span style={{background:"#FFF9F0",color:H.amber,border:`1px solid ${H.amber}44`,borderRadius:4,padding:"1px 7px",fontSize:10,fontWeight:600}}>Existing</span>:<span style={{background:"#EFF6FF",color:"#1D4ED8",border:"1px solid #BFDBFE",borderRadius:4,padding:"1px 7px",fontSize:10,fontWeight:600}}>New</span>}
                          </div>
                          <div style={{fontSize:12,color:H.muted}}>Platform: {r.platform}</div>
                        </div>
                        <div style={{display:"flex",gap:7,alignItems:"center",flexShrink:0}}>
                          <Badge color={verdictColor(r.verdict)}>{r.verdict}</Badge>
                          {!expandAll&&<span style={{color:H.muted,fontSize:13}}>{isExp?"↑":"↓"}</span>}
                        </div>
                      </div>
                      {isExp&&(
                        <div style={{borderTop:`1px solid ${H.light}`,padding:"16px 18px 20px",background:H.offwhite}}>
                          <div style={{background:H.white,border:`1px solid ${H.border}`,borderRadius:7,padding:"8px 12px",fontSize:12,color:H.muted,marginBottom:14}}>🔗 {r.logic_chain}</div>
                          {CAT_DIMS.map(d=>(
                            <div key={d} style={{marginBottom:10}}>
                              <div style={{display:"flex",justifyContent:"space-between",marginBottom:4}}>
                                <span style={{fontSize:12,color:H.text,fontWeight:500}}>{d} <span style={{color:H.subtle,fontWeight:400}}>({catWeights[d]}%)</span></span>
                                <span style={{fontSize:11,color:H.muted,fontStyle:"italic",maxWidth:"55%",textAlign:"right"}}>{r.rationale?.[d]}</span>
                              </div>
                              <ScoreBar score={r.scores?.[d]||0}/>
                            </div>
                          ))}
                          <div style={{background:H.greenBg,border:"1px solid #BBF7D0",borderRadius:8,padding:"10px 14px",marginTop:14,marginBottom:8,fontSize:13,color:"#166534"}}>💡 {r.opportunity_hypothesis}</div>
                          <div style={{background:"#EFF6FF",border:"1px solid #BFDBFE",borderRadius:8,padding:"10px 14px",marginBottom:8,fontSize:12,color:"#1E40AF"}}>📈 <strong>Why not just more ketchup/mayo:</strong> {r.incremental_value_case}</div>
                          <div style={{background:"#FAF5FF",border:"1px solid #E9D5FF",borderRadius:8,padding:"10px 14px",marginBottom:8,fontSize:12,color:"#6B21A8"}}>🔍 <strong>What data misses:</strong> {r.what_data_misses}</div>
                          <div style={{background:verdictBg(r.verdict),border:`1px solid ${verdictColor(r.verdict)}33`,borderRadius:8,padding:"10px 14px",marginBottom:14}}>
                            <span style={{fontSize:11,color:verdictColor(r.verdict),fontWeight:700,textTransform:"uppercase"}}>Verdict: {r.verdict} — </span>
                            <span style={{fontSize:12,color:H.muted}}>{r.verdict_rationale}</span>
                          </div>
                          <div>
                            <div style={{fontSize:11,color:H.muted,marginBottom:4}}>Notes</div>
                            <textarea value={notes[noteKey]||""} onChange={e=>setNotes(n=>({...n,[noteKey]:e.target.value}))} placeholder="Add notes, flags or follow-up actions…" style={{width:"100%",background:H.white,border:`1px solid ${H.border}`,borderRadius:7,padding:"8px 10px",color:H.text,fontSize:12,outline:"none",resize:"vertical",minHeight:52,boxSizing:"border-box"}}/>
                          </div>
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            )}

            {/* CHARTS TAB */}
            {activeTab==="charts"&&<ChartsTab sTrends={sTrends} sCats={sCats}/>}

            {/* BLIND SPOTS TAB */}
            {activeTab==="blindspots"&&(
              <div>
                <p style={{fontSize:13,color:H.muted,lineHeight:1.6,marginBottom:16}}>Opportunities traditional category data would miss — emerging from consumer behaviour, cooking occasions and unmet needs rather than existing category definitions.</p>
                {blindSpots.length===0&&<div style={{color:H.muted,fontSize:13,padding:"20px 0"}}>No blind spots yet — complete Stage 2 first.</div>}
                {blindSpots.map((b,i)=>(
                  <div key={i} style={cardStyle}>
                    <div style={{padding:"16px 18px"}}>
                      <div style={{display:"flex",alignItems:"flex-start",justifyContent:"space-between",gap:8,marginBottom:10,flexWrap:"wrap"}}>
                        <div style={{fontWeight:700,fontSize:14,color:H.navy,fontFamily:"Georgia,serif"}}>{b.opportunity}</div>
                        <span style={{background:b.priority==="High"?H.amberBg:H.light,color:b.priority==="High"?H.amber:H.muted,border:`1px solid ${b.priority==="High"?H.amber+"44":H.border}`,borderRadius:6,padding:"3px 10px",fontSize:11,fontWeight:600,flexShrink:0}}>{b.priority}</span>
                      </div>
                      <div style={{fontSize:13,color:H.muted,lineHeight:1.6,marginBottom:10}}>{b.description}</div>
                      <div style={{fontSize:12,color:H.text,marginBottom:5}}>📊 <strong>Why data misses it:</strong> {b.why_data_misses}</div>
                      <div style={{fontSize:12,color:H.text,marginBottom:5}}>🏷 <strong>Heinz angle:</strong> {b.heinz_angle}</div>
                      <div style={{fontSize:12,color:H.text}}>📦 <strong>Product territory:</strong> {b.product_territory}</div>
                    </div>
                  </div>
                ))}
              </div>
            )}

            {/* RECOMMENDATIONS TAB */}
            {activeTab==="recommendations"&&(
              <div>
                {[
                  {label:"✅ Go Deep",items:goDeep,color:H.green,bg:H.greenBg,border:H.green+"33"},
                  {label:"🔍 Explore Further",items:explore,color:H.amber,bg:H.amberBg,border:H.amber+"33"},
                  {label:"⛔ Stop",items:stopItems,color:H.red2,bg:H.redBg,border:H.red2+"33"},
                ].map(({label,items,color,bg,border})=>
                  items.length>0&&(
                    <div key={label} style={{marginBottom:24}}>
                      <div style={{fontWeight:700,fontSize:14,color,marginBottom:10}}>{label} ({items.length})</div>
                      {items.map((r,i)=>{
                        const noteKey=`cat_${r.category}`;
                        return (
                          <div key={i} style={{background:bg,border:`1px solid ${border}`,borderRadius:12,padding:"14px 18px",marginBottom:8}}>
                            <div style={{display:"flex",justifyContent:"space-between",gap:8,flexWrap:"wrap",marginBottom:6}}>
                              <div style={{display:"flex",alignItems:"center",gap:8,flexWrap:"wrap"}}>
                                <span style={{fontWeight:700,fontSize:14,color:H.text}}>{r.category}</span>
                                {r.heinzAlreadyPlays?<span style={{background:"#FFF9F0",color:H.amber,border:`1px solid ${H.amber}44`,borderRadius:4,padding:"1px 6px",fontSize:10,fontWeight:600}}>Existing</span>:<span style={{background:"#EFF6FF",color:"#1D4ED8",border:"1px solid #BFDBFE",borderRadius:4,padding:"1px 6px",fontSize:10,fontWeight:600}}>New</span>}
                              </div>
                              <div style={{fontSize:12,color:H.muted}}>Score: {r.weighted?.toFixed(1)}/5 · {r.platform}</div>
                            </div>
                            <div style={{fontSize:12,color:H.muted,marginBottom:6}}>🔗 {r.logic_chain}</div>
                            <div style={{fontSize:13,color:H.text,marginBottom:label==="⛔ Stop"?0:6}}>{r.opportunity_hypothesis}</div>
                            {label!=="⛔ Stop"&&<div style={{fontSize:12,color:H.muted,fontStyle:"italic"}}>{r.incremental_value_case||r.verdict_rationale}</div>}
                            {notes[noteKey]&&<div style={{fontSize:11,background:H.white,border:`1px solid ${H.border}`,borderRadius:6,padding:"6px 10px",marginTop:8,color:H.muted}}>📝 {notes[noteKey]}</div>}
                          </div>
                        );
                      })}
                    </div>
                  )
                )}
              </div>
            )}
          </div>
        )}
      </div>
      <style>{`@keyframes spin{to{transform:rotate(360deg)}}input::placeholder,textarea::placeholder{color:#9CA3AF}*{box-sizing:border-box}select option{background:#fff;color:#1A1A2E}`}</style>
    </div>
  );
}
