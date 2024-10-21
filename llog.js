const generalSign = document.getElementById('generalSign');
const logUp= document.getElementById('logup');
const logIn = document.getElementById('login');

logUp.addEventListener('click', () => {
    generalSign.classList.add("active");
});

logIn.addEventListener('click', () => {
    generalSign.classList.remove("active");
});