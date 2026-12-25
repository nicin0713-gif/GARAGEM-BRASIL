
const KEY = "garagemBR_save_v1";

const defaults = {
  credits: 1000,
  xp: 0,
  level: 1,
  cars: ["Gol Quadrado"],
  selectedCar: "Gol Quadrado",
  color: "#d71920",
  suspension: 3,
  wheels: 17,
  missionDone: false,
  inventory: []
};

function loadGame() {
  try {
    const saved = JSON.parse(localStorage.getItem(KEY));
    return saved ? { ...defaults, ...saved } : { ...defaults };
  } catch {
    return { ...defaults };
  }
}

let game = loadGame();

function saveGame() {
  localStorage.setItem(KEY, JSON.stringify(game));
}

function updateUI() {
  const credits = document.getElementById("credits");
  const xp = document.getElementById("xp");
  const level = document.getElementById("level");
  const count = document.getElementById("carsCount");

  if (credits) credits.textContent = game.credits;
  if (xp) xp.textContent = game.xp;
  if (level) level.textContent = String(game.level).padStart(2, "0");
  if (count) count.textContent = game.cars.length;

  const name = document.getElementById("carName");
  if (name) name.textContent = game.selectedCar;

  const suspension = document.getElementById("suspension");
  if (suspension) suspension.value = game.suspension;

  const wheels = document.getElementById("wheels");
  if (wheels) wheels.value = game.wheels;

  const wheelSize = document.getElementById("wheelSize");
  if (wheelSize) wheelSize.textContent = `ARO ${game.wheels}`;

  const mission = document.getElementById("missionButton");
  if (mission) {
    mission.textContent = game.missionDone ? "CONCLUÍDA" : "CONCLUIR";
    mission.disabled = game.missionDone;
  }

  document.querySelectorAll(".vehicle").forEach(button => {
    button.classList.toggle("active", button.dataset.car === game.selectedCar);
  });

  const car = document.getElementById("carDisplay");
  if (car) {
    car.style.color = game.color;
    car.style.transform = `scale(${1 + (game.wheels - 17) * 0.008})`;
    car.style.marginTop = `${(3 - game.suspension) * 5}px`;
  }
}

document.querySelectorAll(".vehicle").forEach(button => {
  button.addEventListener("click", () => {
    game.selectedCar = button.dataset.car;
    const car = document.getElementById("carDisplay");
    if (car) car.textContent = button.dataset.icon;
    saveGame();
    updateUI();
  });
});

document.querySelectorAll(".paint").forEach(button => {
  button.addEventListener("click", () => {
    game.color = button.dataset.color;
    saveGame();
    updateUI();
  });
});

document.getElementById("suspension")?.addEventListener("input", event => {
  game.suspension = Number(event.target.value);
  saveGame();
  updateUI();
});

document.getElementById("wheels")?.addEventListener("input", event => {
  game.wheels = Number(event.target.value);
  saveGame();
  updateUI();
});

document.getElementById("saveCar")?.addEventListener("click", () => {
  game.xp += 100;
  game.level = Math.floor(game.xp / 1000) + 1;
  saveGame();
  updateUI();
  alert("Projeto salvo na sua garagem! +100 XP");
});

document.getElementById("missionButton")?.addEventListener("click", () => {
  if (game.missionDone) return;
  game.missionDone = true;
  game.credits += 500;
  game.xp += 200;
  game.level = Math.floor(game.xp / 1000) + 1;
  saveGame();
  updateUI();
  alert("Missão concluída! Você ganhou 500 créditos e 200 XP.");
});

updateUI();
