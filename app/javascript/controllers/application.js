import { Application } from "@hotwired/stimulus"

const application = Application.start()

// Configure Stimulus development experience
application.debug = false
window.Stimulus   = application

export { application }

const synth = window.speechSynthesis;
const buttonTexts = document.querySelectorAll('button');
buttonTexts.forEach(button => {
    button.addEventListener('click', (event) => {
        const postText = event.currentTarget.dataset.text;
        const utterance = new SpeechSynthesisUtterance(postText);
        synth.speak(utterance);
    });
})
