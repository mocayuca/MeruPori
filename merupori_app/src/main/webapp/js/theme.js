
/*======================================
    ダークモード・ライトモード切替
======================================*/

document.addEventListener("DOMContentLoaded", () => {

    const themeToggle = document.getElementById("themeToggle");
    const root = document.documentElement;

    // 前回選択したテーマを復元
    const savedTheme = localStorage.getItem("secret-market-theme") || "dark";
    root.dataset.theme = savedTheme;

    // テーマ切り替え
    if (themeToggle) {
        themeToggle.addEventListener("click", () => {

            const nextTheme =
                root.dataset.theme === "dark" ? "light" : "dark";

            root.dataset.theme = nextTheme;
            localStorage.setItem("secret-market-theme", nextTheme);

        });
    }

});


/*======================================
    パスワードの表示・非表示
    パスワード一致確認
======================================*/

document.addEventListener("DOMContentLoaded", () => {

    // パスワード表示・非表示
    const toggleButtons =
        document.querySelectorAll(".password-toggle");

    toggleButtons.forEach((toggle) => {

        toggle.addEventListener("click", () => {

            const targetId =
                toggle.getAttribute("data-password-target");

            const password = document.getElementById(targetId);

            if (!password) return;

            if (password.type === "password") {

                password.type = "text";
                toggle.textContent = "🙈";
                toggle.setAttribute("aria-label", "パスワードを隠す");

            } else {

                password.type = "password";
                toggle.textContent = "👁";
                toggle.setAttribute("aria-label", "パスワードを表示");

            }

        });

    });

    // パスワード一致確認
    const form = document.querySelector(".login-form");
    const password = document.getElementById("password");
    const passwordConfirm = document.getElementById("passwordConfirm");
    const passwordError = document.getElementById("passwordError");

    // 必要な要素がある画面だけ実行
    if (form && password && passwordConfirm && passwordError) {

        form.addEventListener("submit", (event) => {

            // 文字数チェック
            if (password.value.length < 8 || password.value.length > 50) {

                event.preventDefault();

                passwordError.textContent =
                    "※パスワードは8～50字で入力してください。";

                passwordError.classList.add("show");
                password.focus();

                return;
            }

            // 一致チェック
            if (password.value !== passwordConfirm.value) {

                event.preventDefault();

                passwordError.textContent =
                    "※ パスワードが一致しません。もう一度入力してください。";

                passwordError.classList.add("show");
                passwordConfirm.focus();

                return;
            }

            // エラーを非表示
            passwordError.textContent = "";
            passwordError.classList.remove("show");

        });

        // 確認用パスワードを入力し直したらエラーを消す
        passwordConfirm.addEventListener("input", () => {

            passwordError.textContent = "";
            passwordError.classList.remove("show");

        });

    }

});


/*======================================
    ログアウト確認ダイアログ
======================================*/

document.addEventListener("DOMContentLoaded", () => {

    const logoutButton = document.getElementById("logoutButton");
    const logoutModal = document.getElementById("logoutModal");
    const cancelLogout = document.getElementById("cancelLogout");

    // ログアウト関連の要素がない画面では何もしない
    if (!logoutButton || !logoutModal || !cancelLogout) return;

    // ログアウトボタンを押したとき
    logoutButton.addEventListener("click", (event) => {

        event.preventDefault();

        logoutModal.classList.add("active");

    });

    // キャンセルボタン
    cancelLogout.addEventListener("click", () => {

        logoutModal.classList.remove("active");

    });

    // 背景をクリックしたとき
    logoutModal.addEventListener("click", (event) => {

        if (event.target === logoutModal) {

            logoutModal.classList.remove("active");

        }

    });

    // Escapeキーで閉じる
    document.addEventListener("keydown", (event) => {

        if (event.key === "Escape") {

            logoutModal.classList.remove("active");

        }

    });

});


// ========================================
// めるにゃのランダムメッセージ
// ========================================

document.addEventListener("DOMContentLoaded", function () {

    const messageElement = document.getElementById("merunyanMessage");
    const mascot = document.querySelector(".mascot-image");

    // めるにゃがいるページだけ実行
    if (!messageElement) {
        return;
    }

    const userName = messageElement.dataset.username || "";
	

	// マイページでは固定メッセージを表示
	const isMyPage = document.querySelector(".mypage-profile");

	if (isMyPage) {
	    messageElement.innerHTML = `
	        ようこそ、秘密の市場へ ✧<br>
	        ここでは ${userName} さんの情報を<br>
	        確認できるよ！<br>
	        <span class="mascot-hint">✧ めるにゃクリックで占い ✧</span>
	    `;
	    return;
	}


    // 前回と同じメッセージが連続しないようにする
    let previousIndex = -1;

    // メッセージを更新する関数
    function updateMerunyanMessage() {

        // 現在時刻を取得
        const now = new Date();
        const hours = String(now.getHours()).padStart(2, "0");
        const minutes = String(now.getMinutes()).padStart(2, "0");
        const currentTime = hours + ":" + minutes;

        // メッセージ一覧
        const messages = [
            `やあ！${userName} さん！<br>森の市場へようこそ。<br>素敵な宝物を探してみてね！`,
            `今日も森はにぎやかだよ！<br>新しい宝物が届いているかも？`,
            `ぼく！占いがとくいなんだ！クリックしてね☆彡`,
            `お気に入りの一品は見つかった？<br>森の中を探検してみよう！`,
            `こんにちは！<br>今日はどんな宝物に出会えるかな？`,
            `おや？新しい商品があるみたい！<br>さっそく見に行ってみよう！`,
            `森の市場へようこそ！<br>素敵な出会いがありますように♪`,
            `お買い物も出品も大歓迎！<br>今日も楽しい一日にしようね！`,
            `めるにゃだよ！<br>気になる商品は早めにチェックしてね！`,
            `宝物探しのお手伝いは任せて！<br>今日もいっぱい楽しんでね！`,
            `あまりさわられると、くすぐったいよ～！<br>${userName} さん・・・`,
            `なやんだら<br>カテゴリー検索がおすすめだよ！`,
            `${userName} さんも、<br>出品してみたら？`,
            `え？今の時間？<br>えっと～${currentTime}だよ！<br>${userName} さん`
        ];

        // 前回と違うメッセージを選ぶ
        let randomIndex;

        do {
            randomIndex = Math.floor(Math.random() * messages.length);
        } while (messages.length > 1 && randomIndex === previousIndex);

        previousIndex = randomIndex;

        messageElement.innerHTML = messages[randomIndex];
    }

    // ページ読み込み時に最初のメッセージを表示
    updateMerunyanMessage();

    // めるにゃにカーソルを合わせたとき
    if (mascot) {
        mascot.addEventListener("mouseenter", updateMerunyanMessage);
    }

});


// ========================================
// めるにゃのランダムアニメーション
// ========================================

document.addEventListener("DOMContentLoaded", function () {

    const mascot = document.querySelector(".mascot-image");

    if (!mascot) return;

    // ランダムに選ぶ動き
    const motions = [
        "motion-jump",
        "motion-sway",
        "motion-tilt",
        "motion-shake",
        "motion-pop"
    ];

    let previousMotion = "";

    function playRandomMotion() {

        // 前回と同じ動きが連続しないようにする
        const choices = motions.filter(
            motion => motion !== previousMotion
        );

        const motion =
            choices[Math.floor(Math.random() * choices.length)];

        previousMotion = motion;

        mascot.classList.remove(...motions);

        // アニメーションを再実行
        void mascot.offsetWidth;

        mascot.classList.add(motion);

        // 終了後にクラスを削除
        mascot.addEventListener("animationend", function handler() {
            mascot.classList.remove(motion);
            mascot.removeEventListener("animationend", handler);
        });

    }

    // 最初の動き
    setTimeout(playRandomMotion, 1000);

    // 4〜8秒ごとにランダムで動く
    function scheduleNextMotion() {

        const delay = 4000 + Math.random() * 4000;

        setTimeout(function () {

            playRandomMotion();
            scheduleNextMotion();

        }, delay);

    }

    scheduleNextMotion();

});


/* パスワード変更画面*/

document.addEventListener("DOMContentLoaded", () => {

    const toggleButton = document.getElementById("passwordToggle");
    const formArea = document.getElementById("passwordFormArea");
    const cancelButton = document.getElementById("passwordCancel");
    const passwordForm = document.querySelector(".password-form");

    if (!toggleButton || !formArea || !cancelButton) {
        return;
    }

    // フォームの開閉
    toggleButton.addEventListener("click", () => {

        const isHidden = formArea.hidden;

        formArea.hidden = !isHidden;

        toggleButton.textContent = isHidden
            ? "閉じる"
            : "パスワードを変更";

        toggleButton.setAttribute("aria-expanded", String(isHidden));
    });

    // キャンセル
    cancelButton.addEventListener("click", () => {

        formArea.hidden = true;

        toggleButton.textContent = "パスワードを変更";
        toggleButton.setAttribute("aria-expanded", "false");

        if (passwordForm) {
            passwordForm.reset();
        }
    });

});
