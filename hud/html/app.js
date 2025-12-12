
function setProgress(element, percent){
  if(percent == null) percent = 0;
  percent = Math.max(0, Math.min(100, Math.round(percent)));
  const circle = element.querySelector('.progress');
  const radius = 42;
  const circumference = 2 * Math.PI * radius; // 263.893...
  const offset = circumference * (1 - percent / 100);
  circle.style.strokeDasharray = `${circumference}`;
  circle.style.strokeDashoffset = `${offset}`;
}


document.querySelectorAll('.hud-item').forEach(el=>{
  setProgress(el, 100);
});


window.addEventListener('message', (ev) => {
  const d = ev.data;
  if(!d || d.action !== 'updateHUD') return;

  const map = {
    health: d.health,
    armor: d.armor,
    food: d.food,
    water: d.water
  };

  Object.keys(map).forEach(key=>{
    const el = document.querySelector(`.hud-item[data-key="${key}"]`);
    if(!el) return;
    const val = map[key];
    setProgress(el, val);
    // si tu veux afficher un petit texte de pourcentage dans le futur :
    // el.querySelector('.pct')?.textContent = `${val}%`;
  });
});
