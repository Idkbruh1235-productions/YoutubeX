const $ = id => document.getElementById(id);
function play(text) {
  const found = text.match(/(?:v=|youtu\.be\/|shorts\/|embed\/)([\w-]{11})/);
  $("msg").textContent = found ? "" : "That doesn't look like a YouTube video link.";
  $("player").hidden = !found;
  if (found) $("player").src = "https://www.youtube.com/embed/" + found[1] + "?autoplay=1";
}
document.querySelector("form").onsubmit = e => { e.preventDefault(); play($("link").value); };
const start = new URLSearchParams(location.search).get("link");
if (start) { $("link").value = start; play(start); }
