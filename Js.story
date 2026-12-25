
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

const parts = [
  { id: "wheel", name: "Rodão esportivo", icon: "🛞", description: "Visual esportivo para seu projeto.", price: 300 },
  { id: "air", name: "Suspensão a ar", icon: "🔧", description: "Deixe seu carro ainda mais baixo.", price: 500 },
  { id: "sound", name: "Som automotivo", icon: "🔊", description: "Som para acompanhar seu rolê.", price: 250 },
  { id: "turbo", name: "Kit turbo", icon: "💨", description: "Um toque de preparação.", price: 700 },
  { id: "paint", name: "Pintura especial", icon: "🎨", description: "Dê personalidade ao veículo.", price: 200 },
  { id: "tire", name: "Pneu perfil baixo", icon: "⚙️", description: "Complemente o visual das rodas.", price: 350 }
];

const cars = [
  { id: "chevette", name: "Chevette", icon: "🚘", price: 1200 },
  { id: "opala", name: "Opala", icon: "🚙", price: 1800 },
  { id: "saveiro", name: "Saveiro", icon: "🛻", price: 1500 },
  { id: "uno", name: "Uno", icon: "🚗", price: 1000 },
  { id: "voyage", name: "Voyage", icon: "🚘", price: 1300 }
];

function saveGame() {
  localStorage.setItem(KEY, JSON.stringify(game));
}

function updateWallet() {
  const wallet = document.getElementById("credits");
  if (wallet) wallet.textContent = game.credits;
}

function buyItem(item, type) {
  const alreadyOwned = type === "part"
    ? game.inventory.includes(item.id)
    : game.cars.includes(item.name);

  if (alreadyOwned) {
    alert("Você já possui este item!");
    return;
  }

  if (game.credits < item.price) {
    alert("Créditos insuficientes! Complete missões para ganhar mais.");
    return;
  }

  game.credits -= item.price;

  if (type === "part") {
    game.inventory.push(item.id);
  } else {
    game.cars.push(item.name);
  }

  saveGame();
  updateWallet();
  renderShop();
  alert(`${item.name} comprado com sucesso!`);
}

function createCard(item, type) {
  const owned = type === "part"
    ? game.inventory.includes(item.id)
    : game.cars.includes(item.name);

  const card = document.createElement("article");
  card.className = "shop-card";

  const icon = document.createElement("div");
  icon.className = "item-icon";
  icon.textContent = item.icon;

  const title = document.createElement("h3");
  title.textContent = item.name;

  const description = document.createElement("p");
  description.textContent = item.description || "Veículo para sua garagem.";

  const price = document.createElement("p");
  price.textContent = `💰 ${item.price} créditos`;

  const button = document.createElement("button");
  button.textContent = owned ? "ADQUIRIDO" : "COMPRAR";
  button.disabled = owned;
  if (!owned) {
    button.addEventListener("click", () => buyItem(item, type));
  }

  card.append(icon, title, description, price, button);
  return card;
}

function renderShop() {
  const partsContainer = document.getElementById("partsShop");
  const carsContainer = document.getElementById("carsShop");

  if (partsContainer) {
    partsContainer.replaceChildren(
      ...parts.map(item => createCard(item, "part"))
    );
  }

  if (carsContainer) {
    carsContainer.replaceChildren(
      ...cars.map(item => createCard(item, "car"))
    );
  }
}

updateWallet();
renderShop();
