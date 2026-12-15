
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
