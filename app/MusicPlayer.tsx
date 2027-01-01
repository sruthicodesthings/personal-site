"use client";
import {useEffect,useRef,useState} from "react";
export type Track={id:string;title:string;artist:string|null;album:string|null;audio_url:string;cover_url:string|null;playlist:string|null};
export default function MusicPlayer({tracks}:{tracks:Track[]}){
const audio=useRef<HTMLAudioElement>(null),[index,setIndex]=useState(0),[playing,setPlaying]=useState(false),[position,setPosition]=useState(0),[duration,setDuration]=useState(0),[volume,setVolume]=useState(.65),[playlist,setPlaylist]=useState("all"),[error,setError]=useState("");
const playlists=Array.from(new Set(tracks.map(t=>t.playlist).filter((p):p is string=>!!p)));
const queue=tracks.filter(t=>playlist==="all"||t.playlist===playlist);
const active=queue[Math.min(index,Math.max(0,queue.length-1))];
useEffect(()=>{setIndex(0);setPlaying(false)},[playlist]);
useEffect(()=>{if(!audio.current)return;audio.current.volume=volume},[volume]);
useEffect(()=>{const el=audio.current;if(!el)return;el.pause();el.load();setPosition(0);setDuration(0);if(playing&&active){el.play().catch(()=>setPlaying(false))}},[active?.id]);
async function toggle(){const el=audio.current;if(!el||!active)return;if(playing){el.pause();setPlaying(false)}else{try{await el.play();setError("");setPlaying(true)}catch{setError("Playback could not start. Try another track.")}}}
function skip(delta:number){if(!queue.length)return;setIndex(i=>(i+delta+queue.length)%queue.length)}
const time=(n:number)=>Number.isFinite(n)?Math.floor(n/60)+":"+String(Math.floor(n%60)).padStart(2,"0"):"0:00";
return <section className="jukebox" aria-label="Music player"><div className="jukeboxBar"><strong>music player</strong><span>♪</span></div><div className="jukeboxMain">{active?.cover_url?<img className="jukeboxCover" src={active.cover_url} alt="Album cover"/>:<div className="jukeboxCover jukeboxDisc" aria-hidden="true">♪</div>}<div className="jukeboxInfo"><strong>{active?.title||"No songs added yet"}</strong><span>{active?.artist||""}{active?.album?" · "+active.album:""}</span><span className="jukeboxTime">{time(position)} / {time(duration)}</span></div></div>
<audio ref={audio} src={active?.audio_url} preload="metadata" onTimeUpdate={e=>setPosition(e.currentTarget.currentTime)} onLoadedMetadata={e=>setDuration(e.currentTarget.duration)} onEnded={()=>skip(1)} onError={()=>{if(active)setError("This audio file could not be played.")}}/>
<input aria-label="Song position" className="jukeboxProgress" type="range" min={0} max={duration||1} step={1} value={Math.min(position,duration||1)} disabled={!active} onChange={e=>{if(audio.current){audio.current.currentTime=Number(e.target.value);setPosition(Number(e.target.value))}}}/>
<div className="jukeboxControls"><button onClick={()=>skip(-1)} disabled={!active} aria-label="Previous song">|&lt;</button><button onClick={toggle} disabled={!active}>{playing?"pause":"play"}</button><button onClick={()=>skip(1)} disabled={!active} aria-label="Next song">&gt;|</button><label>vol <input aria-label="Volume" type="range" min={0} max={1} step={.05} value={volume} onChange={e=>setVolume(Number(e.target.value))}/></label></div>
{playlists.length>0&&<label className="jukeboxPlaylist">playlist <select value={playlist} onChange={e=>setPlaylist(e.target.value)}><option value="all">all songs</option>{playlists.map(p=><option key={p}>{p}</option>)}</select></label>}
{queue.length>0&&<div className="jukeboxQueue">{queue.map((t,i)=><button key={t.id} className={i===index?"selected":""} onClick={()=>{if(i===index)toggle();else setIndex(i)}}>{i+1}. {t.title}{t.artist?" — "+t.artist:""}</button>)}</div>}
{error&&<p className="muted" role="status">{error}</p>}<p className="muted">Choose a song and press play :)</p></section>
}
