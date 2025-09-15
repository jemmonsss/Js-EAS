window.addEventListener("message", function(event) {
    if (event.data.type !== "alert") return;

    const systemName    = event.data.system || "EMERGENCY ALERT SYSTEM";
    const issuer        = event.data.issuer || "Unknown Issuer";
    const message       = event.data.message || "Emergency Alert";
    const sound         = event.data.sound || "alert.mp3";
    const volume        = event.data.volume ?? 0.5;
    const color         = event.data.color || "#FF0000";
    const scrollDirection = event.data.scroll || "none"; // "left" | "right" | "none"
    const scrollSpeed     = Number(event.data.speed) || 10; // seconds
    const popupAnimIn   = event.data.popupIn || event.data.popup || "fade";
    const popupAnimOut  = event.data.popupOut || "fade";
    const showMs        = Number(event.data.duration) || 15000; // 👈 configurable duration

    const easBox = document.getElementById("eas");
    const systemEl = document.getElementById("systemName");
    const issuerEl = document.getElementById("issuer");
    const messageDiv = document.getElementById("message");
    const span = messageDiv.querySelector("span");
    const audio = document.getElementById("alert");

    // Apply system name, colors, and text
    systemEl.innerText = systemName;
    easBox.style.borderColor = color;
    issuerEl.innerText = issuer;
    span.textContent = message;

    // Make sure the UI is visible BEFORE starting animations
    easBox.style.display = "block";

    // ----- Reset + start marquee -----
    span.style.animation = "none";
    span.style.left = "";
    void span.offsetWidth;

    if (scrollDirection === "left") {
        span.style.animation = `scroll-left ${scrollSpeed}s linear infinite`;
    } else if (scrollDirection === "right") {
        span.style.animation = `scroll-right ${scrollSpeed}s linear infinite`;
    } else {
        span.style.animation = "none";
        span.style.left = "0";
    }

    // ----- Entrance animation -----
    easBox.classList.remove("fade-in","slide-in","zoom-in","fade-out","slide-out","zoom-out");
    void easBox.offsetWidth;

    if (popupAnimIn === "slide") easBox.classList.add("slide-in");
    else if (popupAnimIn === "zoom") easBox.classList.add("zoom-in");
    else easBox.classList.add("fade-in");

    // ----- Play sound -----
    audio.src = sound;
    audio.volume = volume;
    audio.play();

    // ----- Exit after configured duration -----
    setTimeout(() => {
        easBox.classList.remove("fade-in","slide-in","zoom-in");
        void easBox.offsetWidth;

        if (popupAnimOut === "slide") {
            easBox.classList.add("slide-out");
        } else if (popupAnimOut === "zoom") {
            easBox.classList.add("zoom-out");
        } else if (popupAnimOut === "fade") {
            easBox.classList.add("fade-out");
        } else {
            // none: hide instantly
            easBox.style.display = "none";
            audio.pause();
            audio.currentTime = 0;
            return;
        }

        // Wait slightly longer than CSS duration (0.6s)
        setTimeout(() => {
            easBox.style.display = "none";
            audio.pause();
            audio.currentTime = 0;
        }, 700);
    }, showMs);
});
