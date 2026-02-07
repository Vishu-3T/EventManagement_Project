
    document.addEventListener("DOMContentLoaded", function () {
        let counterElement = document.getElementById("count-item-1");

    let observer = new IntersectionObserver(
                (entries) => {
        entries.forEach((entry) => {
            if (entry.isIntersecting) {
                counterElement.style.animation = "count 3s linear forwards";
            }
        });
                },
    {threshold: 0.5 } // Trigger when 50% of the element is visible
    );

    observer.observe(counterElement);
    });

document.addEventListener("DOMContentLoaded", function () {
    let counterElement2 = document.getElementById("count-item-2");

    let observer = new IntersectionObserver(
        (entries) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    counterElement2.style.animation = "count2 3s linear forwards";
                }
            });
        },
        { threshold: 0.5 } // Trigger when 50% of the element is visible
    );

    observer.observe(counterElement2);
});

document.addEventListener("DOMContentLoaded", function () {
    let counterElement3 = document.getElementById("count-item-3");

    let observer = new IntersectionObserver(
        (entries) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    counterElement3.style.animation = "count3 3s linear forwards";
                }
            });
        },
        { threshold: 0.5 } // Trigger when 50% of the element is visible
    );

    observer.observe(counterElement3);
});

document.addEventListener("DOMContentLoaded", function () {
    let counterElement4 = document.getElementById("count-item-4");

    let observer = new IntersectionObserver(
        (entries) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    counterElement4.style.animation = "count4 3s linear forwards";
                }
            });
        },
        { threshold: 0.5 } // Trigger when 50% of the element is visible
    );

    observer.observe(counterElement4);
});


