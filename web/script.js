const questions = [
    {
        q: "¿Cuál fue el primer sistema operativo comercialmente exitoso de Microsoft?",
        options: ["Windows 10", "MS-DOS", "OS/2", "Unix"],
        correct: 1
    },
    {
        q: "¿Qué comando de Batch se usa para mostrar texto en pantalla?",
        options: ["print", "show", "echo", "text"],
        correct: 2
    },
    {
        q: "¿Para qué sirve el comando 'sfc /scannow'?",
        options: ["Limpiar archivos temporales", "Verificar integridad de archivos de sistema", "Reiniciar la red", "Desfragmentar el disco"],
        correct: 1
    },
    {
        q: "¿Qué significa DISM?",
        options: ["Data Information System Management", "Disk Interface Service Model", "Deployment Image Servicing and Management", "Digital Integrated System Monitor"],
        correct: 2
    },
    {
        q: "¿En qué década aparecieron los primeros Sistemas Operativos de procesamiento por lotes?",
        options: ["1940s", "1950s", "1970s", "1990s"],
        correct: 1
    }
];

let currentQuestion = 0;
let score = 0;

function startQuiz() {
    currentQuestion = 0;
    score = 0;
    showQuestion();
}

function showQuestion() {
    const area = document.getElementById('question-area');
    const q = questions[currentQuestion];

    let html = `<p class="question">${currentQuestion + 1}. ${q.q}</p>`;
    html += '<div class="options">';
    q.options.forEach((opt, index) => {
        html += `<button class="option-btn" onclick="checkAnswer(${index})">${opt}</button>`;
    });
    html += '</div>';

    area.innerHTML = html;
}

function checkAnswer(idx) {
    const options = document.querySelectorAll('.option-btn');
    const correctIdx = questions[currentQuestion].correct;

    // Disable all buttons to prevent multiple clicks
    options.forEach(btn => btn.style.pointerEvents = 'none');

    if (idx === correctIdx) {
        options[idx].classList.add('correct');
        score++;
    } else {
        options[idx].classList.add('incorrect');
        options[correctIdx].classList.add('correct');
    }

    // Wait 1 second before moving to the next question
    setTimeout(() => {
        currentQuestion++;
        if (currentQuestion < questions.length) {
            showQuestion();
        } else {
            finishQuiz();
        }
    }, 1000);
}

function finishQuiz() {
    const area = document.getElementById('question-area');
    let message = "";

    if (score >= 3) {
        message = `¡Buen trabajo! Has aprobado con ${score}/${questions.length}.`;
        area.innerHTML = `
            <h3>Resultado: ${score}/${questions.length}</h3>
            <p>${message}</p>
            <div style="margin-top: 2rem;">
                <input type="text" id="name-input" placeholder="Tu nombre para el diploma" class="option-btn" style="width: 100%; margin-bottom: 1rem; color: white;">
                <button class="btn btn-primary" onclick="generateDiploma()">Obtener Diploma</button>
            </div>
        `;
    } else {
        message = "Necesitas repasar un poco más. Inténtalo de nuevo para obtener tu diploma.";
        area.innerHTML = `
            <h3>Resultado: ${score}/${questions.length}</h3>
            <p>${message}</p>
            <br>
            <button class="btn btn-primary" onclick="startQuiz()">Reintentar</button>
        `;
    }
}

function generateDiploma() {
    const name = document.getElementById('name-input').value;
    const area = document.getElementById('question-area');

    document.getElementById('user-name-diploma').innerText = name || "ESTUDIANTE PRO";
    document.getElementById('current-date').innerText = new Date().toLocaleDateString();

    area.innerHTML = `<h3>¡Certificado Generado!</h3><p>Felicidades, ${name || 'Estudiante'}. Desliza hacia abajo para verlo.</p>`;
    document.getElementById('diploma-container').style.display = 'block';

    // Smooth scroll to diploma
    document.getElementById('diploma-container').scrollIntoView({ behavior: 'smooth' });
}
