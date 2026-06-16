document.addEventListener("DOMContentLoaded", function () {
    // Busca únicamente las imágenes a las que les pusiste la clase manual
    const imagenesManuales = document.querySelectorAll('.img-scroll-animada');

    const opcionesScroll = {
        root: null,
        rootMargin: "0px 0px -100px 0px", // Se ejecuta 100px antes de que la imagen llene la pantalla para mejor fluidez
        threshold: 0.1 // Se activa cuando se ve el 10% de la imagen
    };

    const scrollObserver = new IntersectionObserver(function (entries, observer) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                const elemento = entry.target;
                // Activa la animación CSS
                elemento.classList.add('scroll-visible');
                // Deja de observar este elemento para mejorar el rendimiento
                observer.unobserve(elemento);
            }
        });
    }, opcionesScroll);

    // Inicializa el observador para tus imágenes marcadas
    imagenesManuales.forEach(imagen => {
        scrollObserver.observe(imagen);
    });
});