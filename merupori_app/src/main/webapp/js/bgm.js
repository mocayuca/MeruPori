
document.addEventListener("DOMContentLoaded", function() {

    var bgm = document.getElementById("loginBgm");
    var bgmToggle = document.getElementById("bgmToggle");

    if (!bgm || !bgmToggle) {
        return;
    }

    // 音量を控えめに設定
    bgm.volume = 0.15;

    // ボタン表示を更新
    function updateButton() {
        var isPlaying = !bgm.paused;

        if (isPlaying) {
            bgmToggle.textContent = "♫ ON";
            bgmToggle.classList.add("is-playing");
        } else {
            bgmToggle.textContent = "♫ OFF";
            bgmToggle.classList.remove("is-playing");
        }
    }

    // BGM再生・停止
    bgmToggle.addEventListener("click", function() {

        if (bgm.paused) {

            var playPromise = bgm.play();

            if (playPromise !== undefined) {
                playPromise.then(function() {
                    updateButton();
                }).catch(function(error) {
                    console.error("BGMを再生できませんでした", error);
                    updateButton();
                });
            }

        } else {
            bgm.pause();
            updateButton();
        }

    });

    // 再生・停止イベント
    bgm.addEventListener("play", updateButton);
    bgm.addEventListener("pause", updateButton);
    bgm.addEventListener("ended", updateButton);

    // 初期表示
    updateButton();

});
