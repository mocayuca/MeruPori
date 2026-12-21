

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
