window.addEventListener('message', function (event) {
    const data = event.data;

    if (data.action === "updateStatus") {
        document.querySelector('.bar.hunger').style.width = data.hunger + '%';
        document.querySelector('.bar.thirst').style.width = data.thirst + '%';
        document.querySelector('.bar.health').style.width = data.health + '%';
    }
});
