


/*======================================
    ダークモード・ライトモード切替
======================================*/
document.addEventListener("DOMContentLoaded", () => {

    const themeToggle = document.getElementById("themeToggle");
    const themeIcon = document.getElementById("themeIcon");
    const root = document.documentElement;

    // 前回選択したテーマを復元
    const savedTheme = localStorage.getItem("secret-market-theme") || "dark";

    root.dataset.theme = savedTheme;

    // 月と太陽のアイコンを更新する関数
    function updateThemeIcon() {

        if (!themeIcon) return;

        if (root.dataset.theme === "dark") {
            themeIcon.textContent = "☾";
        } else {
            themeIcon.textContent = "🌥";
        }
    }

    // 初回表示時にアイコンを設定
    updateThemeIcon();

    // テーマ切り替えボタン
    if (themeToggle) {

        themeToggle.addEventListener("click", () => {

            const nextTheme =
                root.dataset.theme === "dark" ? "light" : "dark";

            root.dataset.theme = nextTheme;

            localStorage.setItem("secret-market-theme", nextTheme);

            // アイコンも切り替える
            updateThemeIcon();

        });
    }

});

/*======================================
    パスワードの表示非表示
======================================*/


document.addEventListener("DOMContentLoaded", () => {

    // パスワード表示・非表示
    const toggleButtons =
        document.querySelectorAll(".password-toggle");

    toggleButtons.forEach((toggle) => {

        toggle.addEventListener("click", () => {

            const targetId =
                toggle.getAttribute("data-password-target");

            const password =
                document.getElementById(targetId);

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
    const passwordConfirm =
        document.getElementById("passwordConfirm");
    const passwordError =
        document.getElementById("passwordError");

    // 登録ボタンを押したとき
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



        // 一致のチェック
        if (password.value !== passwordConfirm.value) {

            // フォーム送信を中止
            event.preventDefault();

            // エラーメッセージを表示
            passwordError.textContent =
                "※ パスワードが一致しません。もう一度入力してください。";

            passwordError.classList.add("show");

            passwordConfirm.focus();

            return;
        }

        // 問題なければエラーを非表示
        passwordError.textContent = "";
        passwordError.classList.remove("show");


    });

    // 確認用パスワードを入力し直したらエラーを消す
    passwordConfirm.addEventListener("input", () => {

        passwordError.textContent = "";
        passwordError.classList.remove("show");

    });


});
