
let timer;
let isRunning = false;
let isWorkMode = true;
let timeLeft;
let totalInitialTime;

const circumference = 2 * Math.PI * 110;

const timeDisplay = document.getElementById('timeDisplay');
const startPauseBtn = document.getElementById('startPauseBtn');
const resetBtn = document.getElementById('resetBtn');
const workTimeInput = document.getElementById('workTime');
const breakTimeInput = document.getElementById('breakTime');
const statusLabel = document.getElementById('statusLabel');
const progressCircle = document.getElementById('progressCircle');

function initTimer() {
    const minutes = isWorkMode ? parseInt(workTimeInput.value) : parseInt(breakTimeInput.value);
    timeLeft = minutes * 60;
    totalInitialTime = timeLeft;
    updateDisplay();
}

function updateDisplay() {
    const minutes = Math.floor(timeLeft / 60);
    const seconds = timeLeft % 60;
    const formattedTime = `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;

    timeDisplay.textContent = formattedTime;

    if (totalInitialTime > 0) {
        const progress = timeLeft / totalInitialTime;
        const offset = circumference - (progress * circumference);
        progressCircle.style.strokeDashoffset = offset;
    }

    const modeText = isWorkMode ? 'Enfoque' : 'Descanso';
    document.title = `(${formattedTime}) ${modeText} | Pomodoro`;
}

function switchMode() {
    isWorkMode = !isWorkMode;

    if (isWorkMode) {
        statusLabel.textContent = "Enfoque";
        document.documentElement.style.setProperty('--color-active', 'var(--color-trabajo)');
        // Cambiar el degradado del botón dinámicamente a tonos rojos
        document.documentElement.style.setProperty('--gradient-start', '#ff4757');
        document.documentElement.style.setProperty('--gradient-end', '#ff6b81');
        if (isRunning) updateButtonState(true);
    } else {
        statusLabel.textContent = "Descanso";
        document.documentElement.style.setProperty('--color-active', 'var(--color-descanso)');
        // Cambiar el degradado del botón dinámicamente a tonos verdes
        document.documentElement.style.setProperty('--gradient-start', '#2ed573');
        document.documentElement.style.setProperty('--gradient-end', '#7bed9f');
        if (isRunning) updateButtonState(true);
    }

    try {
        const audioCtx = new (window.AudioContext || window.webkitAudioContext)();
        const oscillator = audioCtx.createOscillator();
        oscillator.type = 'sine';
        oscillator.frequency.setValueAtTime(isWorkMode ? 523.25 : 659.25, audioCtx.currentTime);
        oscillator.connect(audioCtx.destination);
        oscillator.start();
        oscillator.stop(audioCtx.currentTime + 0.2);
    } catch (e) {
        console.log("Audio bloqueado o no soportado");
    }

    initTimer();
}

function tick() {
    if (timeLeft > 0) {
        timeLeft--;
        updateDisplay();
    } else {
        clearInterval(timer);
        switchMode();
        if (isRunning) {
            timer = setInterval(tick, 1000);
        }
    }
}

function updateButtonState(running) {
    if (running) {
        startPauseBtn.textContent = 'Pausar';
        // Si está corriendo, usamos un degradado ámbar/naranja para denotar la pausa disponible
        document.documentElement.style.setProperty('--gradient-start', '#ffa502');
        document.documentElement.style.setProperty('--gradient-end', '#ff7f50');
    } else {
        startPauseBtn.textContent = 'Iniciar';
        if (isWorkMode) {
            document.documentElement.style.setProperty('--gradient-start', '#ff4757');
            document.documentElement.style.setProperty('--gradient-end', '#ff6b81');
        } else {
            document.documentElement.style.setProperty('--gradient-start', '#2ed573');
            document.documentElement.style.setProperty('--gradient-end', '#7bed9f');
        }
    }
}

startPauseBtn.addEventListener('click', () => {
    if (isRunning) {
        clearInterval(timer);
        isRunning = false;
        updateButtonState(false);
    } else {
        timer = setInterval(tick, 1000);
        isRunning = true;
        updateButtonState(true);
    }
});

resetBtn.addEventListener('click', () => {
    clearInterval(timer);
    isRunning = false;
    isWorkMode = true;
    statusLabel.textContent = "Enfoque";
    document.documentElement.style.setProperty('--color-active', 'var(--color-trabajo)');
    updateButtonState(false);
    initTimer();
});

workTimeInput.addEventListener('change', () => {
    if (workTimeInput.value < 1) workTimeInput.value = 1;
    if (isWorkMode && !isRunning) initTimer();
});

breakTimeInput.addEventListener('change', () => {
    if (breakTimeInput.value < 1) breakTimeInput.value = 1;
    if (!isWorkMode && !isRunning) initTimer();
});

initTimer();