const controls = document.getElementById("review-controls")
const ratingHtml = document.getElementById("review-rating");
const likedHtml = document.getElementById("review-liked");
const ratingInput = document.getElementById("review_rating");
const likedInput = document.getElementById("review_liked");
change_review_controls()

async function change_review_controls() {
  if (controls) {
    controls.classList.add(`review-controls-js`)
  }

  if (ratingHtml) {
    console.log(ratingHtml.classList)
    const starsHtml = []
    for (let i = 1; i <= 5; i++) {
      starsHtml.push(`<i id="review-star-${i}" class="bi bi-star unselected"></i>`)
    }
    ratingHtml.innerHTML = starsHtml.join("");
  }

  if (likedHtml) {
    likedHtml.innerHTML = `<i id="review-liked" class="bi bi-heart unselected"></i>`;
  }
}

// Listeners

document.addEventListener("click", (event) => {
  if (event.target.id.startsWith("review-star-")) {
    var starNum = event.target.id.at(-1)
    var starSide = event.offsetX > event.target.getBoundingClientRect().width / 2 ? "right" : "left";  

    ratingInput.value = starSide == "left" ? starNum * 2 - 1 : starNum * 2
    const newStarsHtml = []

    for (let i = 1; i <= 5; i++) {
      if (starNum > i || starNum == i && starSide == "right") {
        newStarsHtml.push(`<i id="review-star-${i}" class="bi bi-star-fill selected"></i>`)
      } else if (starNum == i && starSide == "left") {
        newStarsHtml.push(`<i id="review-star-${i}" class="bi bi-star-half halfselected"></i>`)
      } else {
        newStarsHtml.push(`<i id="review-star-${i}" class="bi bi-star unselected"></i>`)
      };
    };
    ratingHtml.innerHTML = newStarsHtml.join("")
  };

  if (event.target.id == "review-liked") {
    if (event.target.classList.contains("selected")) {
      likedHtml.innerHTML = `<i id="review-liked" class="bi bi-heart unselected"></i>`
      likedInput.value = "0"
    } else {
      likedHtml.innerHTML = `<i id="review-liked" class="bi bi-heart-fill selected"></i>`
      likedInput.value = "1" 
    };
    console.log(likedInput.value)
  };
});
