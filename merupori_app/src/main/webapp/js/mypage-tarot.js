(() => {
	const TAROT_DECK = [
		{
			name: "Ⅰ 魔術師（めるにゃの杖）",
			rank: "大吉",
			message: "狙っていた掘り出し物に手が届く日。直感を信じて動いてみて。",
			luckyItem: "ラッキーアイテム：光る小物・アクセサリー"
		},
		{
			name: "Ⅱ 女教皇（静寂の帳）",
			rank: "中吉",
			message: "焦らず比較すると良い条件が見つかるよ。説明文をよく読むのが吉。",
			luckyItem: "ラッキーアイテム：本・手帳"
		},
		{
			name: "Ⅸ 隠者（森の灯火）",
			rank: "吉",
			message: "一人の時間で集中力が高まる日。出品物の見直しにも向いているよ。",
			luckyItem: "ラッキーアイテム：温かい飲み物"
		},
		{
			name: "Ⅹ 運命の輪（歯車）",
			rank: "中吉",
			message: "思わぬ再出品やタイムセールに遭遇するかも。こまめな確認が鍵。",
			luckyItem: "ラッキーアイテム：時計・鍵モチーフ"
		},
		{
			name: "ⅩⅦ 星（夜空の道標）",
			rank: "大吉",
			message: "取引も気分も上向き。気持ちの良いやり取りができそうだよ。",
			luckyItem: "ラッキーアイテム：星や月のモチーフ"
		},
		{
			name: "ⅩⅧ 月（おぼろ森）",
			rank: "小吉",
			message: "少しミステリアスな展開。写真や状態の確認は念入りにね。",
			luckyItem: "ラッキーアイテム：オルゴール・布小物"
		}
	];

	const trigger = document.getElementById("tarotTrigger");
	const modal = document.getElementById("tarotModal");
	const closeBtn = document.getElementById("closeTarotModal");
	const cards = Array.from(document.querySelectorAll(".tarot-card"));
	const resultBox = document.getElementById("tarotResult");
	const cardNameEl = document.getElementById("tarotCardName");
	const rankEl = document.getElementById("tarotRank");
	const messageEl = document.getElementById("tarotMessage");
	const luckyItemEl = document.getElementById("tarotLuckyItem");
	const retryBtn = document.getElementById("retryTarotBtn");
	const titleEl = document.getElementById("tarotTitle");

	if (!trigger || !modal) return;

	let drawnDeck = [];

	function shuffleDeck() {
		const copy = [...TAROT_DECK];
		for (let i = copy.length - 1; i > 0; i--) {
			const j = Math.floor(Math.random() * (i + 1));
			[copy[i], copy[j]] = [copy[j], copy[i]];
		}
		drawnDeck = copy.slice(0, 3);
	}

	function resetGame() {
		shuffleDeck();
		resultBox.hidden = true;
		retryBtn.hidden = true;
		titleEl.textContent = "今日の運勢を1枚選んでね";
		cards.forEach((card) => {
			card.disabled = false;
			card.classList.remove("is-selected");
			const mark = card.dataset.index === "0" ? "☽" : card.dataset.index === "1" ? "✧" : "♡";
			card.innerHTML = `<span class="tarot-card-back">${mark}</span>`;
		});
	}

	function openModal() {
		resetGame();
		modal.classList.add("is-open");
		modal.setAttribute("aria-hidden", "false");
	}

	function closeModal() {
		modal.classList.remove("is-open");
		modal.setAttribute("aria-hidden", "true");
	}

	trigger.addEventListener("click", openModal);
	closeBtn.addEventListener("click", closeModal);
	retryBtn.addEventListener("click", resetGame);

	modal.addEventListener("click", (e) => {
		if (e.target === modal) closeModal();
	});

	cards.forEach((card) => {
		card.addEventListener("click", () => {
			const idx = Number(card.dataset.index);
			const picked = drawnDeck[idx];
			if (!picked) return;

			cards.forEach((c) => {
				c.disabled = true;
			});
			card.classList.add("is-selected");
			card.innerHTML = `<span class="tarot-card-back">${picked.rank}</span>`;

			cardNameEl.textContent = picked.name;
			rankEl.textContent = `運勢：${picked.rank}`;
			messageEl.textContent = picked.message;
			luckyItemEl.textContent = picked.luckyItem;

			resultBox.hidden = false;
			retryBtn.hidden = false;
			titleEl.textContent = "めるにゃの鑑定結果";
		});
	});
})();