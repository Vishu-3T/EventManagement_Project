<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="HomePage.aspx.cs" Inherits="EventManagement_Project.HomePage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"> 
    <script src="HomeCounter.js"></script>
    <style>
      
    .new {
    animation: newAnimation 1s infinite ease-in-out;
    font-family: 'Times New Roman', serif;
    font-size: 18px;
   margin-top:-150px;
    margin-top: 0px;
    padding: 20px 13px;
    position: absolute;
    display: inline-block; /* or block */
    width: 70px;
    height: 70px;
    background-image: url('Images/offer.png');
    background-size: cover;
    background-position: center;
    border-radius: 50%;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2); 
     }

    @keyframes newAnimation {
    0% {
        color: white;
    }
    30% {
        color: black;
    }
    50% {
        color: blue;
    }
    70% {
        color: black;
    }
    100% {
        color: white;
    }
    }

    #Btns1 {
    width: 100px;
     }

/* Counter Design */
     .count-plus {
    text-align: center;
    color: white;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    border-radius: 10px;
    padding: 20px;
    background: rgba(255, 255, 255, 0.2); /* Semi-transparent background */
    width: 150px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15); /* Subtle shadow effect */
    }

     .count-plus:hover {
    transform: translateY(-10px); /* Slight lift effect on hover */
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3); /* Stronger shadow on hover */
    }

    .count-plus h1 {
    font-size: 40px;
    margin-bottom: 10px;
    }

     .count-plus h2 {
    font-size: 18px;
    font-weight: 600;
    letter-spacing: 1px;
        }

        .count-plus i {
    font-size: 40px;
    color: #ffeb3b; /* Gold color for icons */
    transition: color 0.3s ease;
        }

        .count-plus:hover i {
    color: #ffffff; /* Change icon color to white on hover */
        }

        @property --num {
    syntax: '<integer>';
    inherits: true;
    initial-value: 0;
        }

            #count-item-1::after {
    counter-reset: my-counter var(--num);
    content: counter(my-counter);
    margin-left: 5px;
    font-size:28px;
        }

            @keyframes count {
    to {
        --num: 30;
    }
            }

            #count-item-2::after {
    margin-left: 5px;
        font-size:28px;

    counter-reset: my-counter var(--num);
    content: counter(my-counter);
            }

            @keyframes count2 {
    to {
        --num: 467;
    }
            }
    
        #count-item-3::after {
    margin-left: 5px;
        font-size:28px;

    counter-reset: my-counter var(--num);
    content: counter(my-counter);
        }

            @keyframes count3 {
    to {
        --num: 180;
    }
            }

                #count-item-4::after {
    margin-left: 5px;
        font-size:28px;

    counter-reset: my-counter var(--num);
    content: counter(my-counter);
        }

            @keyframes count4 {
    to {
        --num: 12;
    }
        }

/* Container Style */
            #count {
    height: 350px;
    display: flex;
    justify-content: space-around;
    align-items: center;
    background: linear-gradient(to right, #ff416c, #ff4b2b); /* Gradient background */
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1); /* Soft shadow effect */
    margin-top: 20px;
    padding: 20px;
}

        #card-group {
  margin-left: 120px;
  margin-right: 120px;
  margin-top: 20px;
  margin-bottom: 0px;
  height: 600px;
  display: flex;
  justify-content: space-between;
  gap: 20px;
    }

        #card1, #card2, #card3 {
  border: none;
  box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  border-radius: 15px;
  overflow: hidden;
  width: 30%;
  background: white;
    }

    #card1:hover, #card2:hover, #card3:hover {
  transform: scale(1.03);
  box-shadow: 0px 6px 15px rgba(0, 0, 0, 0.3);
    }

        #card1-img, #card2-img, #card3-img {
  border-top-left-radius: 15px;
  border-top-right-radius: 15px;
  object-fit: cover;
  width: 100%;
  height: 265px;
}

        #card1-body, #card2-body, #card3-body {
  text-align: center;
  padding: 20px;
  background: linear-gradient(135deg, #fff 30%, #f8f9fa 100%);
        }

            #card1-title, #card2-title, #card3-title {
  font-size: 22px;
  font-weight: bold;
  color: darkred;
            }

        #card1-text, #card2-text, #card3-text {
  font-size: 16px;
  color: #333;
            }

            #card1-btn, #card2-btn, #card3-btn {
  background-color: darkred;
  border: none;
  padding: 10px 20px;
  font-size: 16px;
  transition: background 0.3s ease, transform 0.2s ease;
  border-radius: 8px;
  color: white;
  cursor: pointer;
            }

                #card1-btn:hover, #card2-btn:hover, #card3-btn:hover {
  background-color: #a60000;
  transform: scale(1.1);
            }

            #card1-footer, #card2-footer, #card3-footer {
  background: #fff;
  border-top: none;
  text-align: center;
  padding: 10px;
  font-size: 14px;
  font-weight: bold;
  color: #777;
        }
           

        section {
            margin-top:30px;
  width: 100%;
  height: 97vh;
}

.swiper-container {
  width: 100%;
  height: 100%;
}

.slide {
  display: flex;
  justify-content: center;
  align-items: center;
  position: relative;
  text-align: center;
  font-size: 18px;
  background: #fff;
  overflow: hidden;
}
.slide-image {
  position: absolute;
  top: -200px;
  left: -200px;
  width: calc(100% + 400px);
  height: calc(100% + 400px);
  background-position: 50% 50%;
  background-size: cover;
}
.slide-title {
  font-size: 4rem;
  line-height: 1;
  max-width: 50%;
  white-space: normal;
  word-break: break-word;
  color: #FFF;
  z-index: 100;
  font-family: 'Oswald', sans-serif;
  text-transform: uppercase;
  font-weight: normal;
}
@media (min-width: 45em) {
  .slide-title {
    font-size: 7vw;
    max-width: none;
  }
}
.slide-title span {
  white-space: pre;
  display: inline-block;
  opacity: 0;
}

.slideshow {
  position: relative;
}
.slideshow-pagination {
  position: absolute;
  bottom: 5rem;
  left: 0;
  width: 100%;
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  align-items: center;
  transition: .3s opacity;
  z-index: 10;
}
.slideshow-pagination-item {
  display: flex;
  align-items: center;
}
.slideshow-pagination-item .pagination-number {
  opacity: 0.5;
}
.slideshow-pagination-item:hover, .slideshow-pagination-item:focus {
  cursor: pointer;
}
.slideshow-pagination-item:last-of-type .pagination-separator {
  width: 0;
}
.slideshow-pagination-item.active .pagination-number {
  opacity: 1;
}
.slideshow-pagination-item.active .pagination-separator {
  width: 10vw;
}
.slideshow-navigation-button {
  position: absolute;
  top: 0;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100%;
  width: 5rem;
  z-index: 1000;
  transition: all .3s ease;
  color: #FFF;
}
.slideshow-navigation-button:hover, .slideshow-navigation-button:focus {
  cursor: pointer;
  background: rgba(0, 0, 0, 0.5);
}
.slideshow-navigation-button.prev {
  left: 0;
}
.slideshow-navigation-button.next {
  right: 0;
}

.pagination-number {
  font-size: 1.8rem;
  color: #FFF;
  font-family: 'Oswald', sans-serif;
  padding: 0 0.5rem;
}

.pagination-separator {
  display: none;
  position: relative;
  width: 40px;
  height: 2px;
  background: rgba(255, 255, 255, 0.25);
  transition: all .3s ease;
}
@media (min-width: 45em) {
  .pagination-separator {
    display: block;
  }
}
.pagination-separator-loader {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: #FFFFFF;
  transform-origin: 0 0;
}


    </style>    <script>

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
                { threshold: 0.5 } // Trigger when 50% of the element is visible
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
                {
                    threshold: 0.5
                } // Trigger when 50% of the element is visible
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



    </script>    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
     <link href="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
<script src="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.min.js"></script>
<script src="//cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
<!------ Include the above in your HEAD tag ---------->

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/Swiper/4.4.1/css/swiper.min.css">
   <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.0.13/css/all.css" integrity="sha384-DNOHZ68U8hZfKXOrtjWvjxusGo9WQnrNx2sqG0tfsghAvtVlRW3tvkXWZh58N9jp" crossorigin="anonymous">
<link href="https://fonts.googleapis.com/css?family=Oswald:500" rel="stylesheet">
<script>!function (e) { "undefined" == typeof module ? this.charming = e : module.exports = e }(function (e, n) { "use strict"; n = n || {}; var t = n.tagName || "span", o = null != n.classPrefix ? n.classPrefix : "char", r = 1, a = function (e) { for (var n = e.parentNode, a = e.nodeValue, c = a.length, l = -1; ++l < c;) { var d = document.createElement(t); o && (d.className = o + r, r++), d.appendChild(document.createTextNode(a[l])), n.insertBefore(d, e) } n.removeChild(e) }; return function c(e) { for (var n = [].slice.call(e.childNodes), t = n.length, o = -1; ++o < t;)c(n[o]); e.nodeType === Node.TEXT_NODE && a(e) }(e), e });
</script>
   
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Swiper/4.4.1/js/swiper.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/2.0.2/TweenMax.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  

    <section>

  <div class="swiper-container slideshow">

    <div class="swiper-wrapper">

      <div class="swiper-slide slide">
        <div class="slide-image" style="background-image: url('Images/imgs28.jpg')"></div>
        <span class="slide-title">Dream Weddings</span>
      </div>

      <div class="swiper-slide slide">
        <div class="slide-image" style="background-image: url('Images/imgs23.jpg')"></div>
        <span class="slide-title">Get Together</span>
      </div>

      <div class="swiper-slide slide">
        <div class="slide-image" style="background-image: url('Images/imgs26.jpg')"></div>
        <span class="slide-title">Birthday Parties</span>
      </div>
         <div class="swiper-slide slide">
        <div class="slide-image" style="background-image: url('Images/imgs20.jpg')"></div>
        <span class="slide-title">Anniversary</span>
      </div>
         <div class="swiper-slide slide">
        <div class="slide-image" style="background-image: url('Images/img3.jpg')"></div>
        <span class="slide-title">Other Events</span>
      </div>

      <!--         <div class="swiper-slide slide">
          <div class="slide-imageswiper-lazy" data-background="https://images.unsplash.com/photo-1538083024336-555cf8943ddc?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=66b476a51b19889e13182c0e4827af18&auto=format&fit=crop&w=1950&q=80">
          </div>
          </div>
          <span class="slide-title">Exotic places</span>
        </div>
      <!--
        <div class="swiper-slide slide">
          <div class="slide-image swiper-lazy" data-background="https://images.unsplash.com/photo-1500375592092-40eb2168fd21?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=e07d2457879a4e15577ec75a31023e47&auto=format&fit=crop&w=2134&q=80">
          </div>
          <span class="slide-title">Meet ocean</span>
        </div>
      
        <div class="swiper-slide slide">
          <div class="slide-image swiper-lazy" data-background="https://images.unsplash.com/photo-1482059470115-0aadd6bf6834?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=267bba9a4e280ec64388fe8fb01e9d1b&auto=format&fit=crop&w=1950&q=80">
          </div>
          <span class="slide-title">Around the world</span>
        </div> -->

    </div>

    <div class="slideshow-pagination"></div>

    <div class="slideshow-navigation">
      <div class="slideshow-navigation-button prev"><span class="fas fa-chevron-left"></span></div>
      <div class="slideshow-navigation-button next"><span class="fas fa-chevron-right"></span></div>
    </div>

  </div>
       
</section>

   <div id="card-group">
  <div id="card1">
    <img src="Images/png1.jpg" id="card1-img" alt="..." style="height:265px;">
    <div id="card1-body">
         
      <h5 id="card1-title">Birthday Parties</h5>
      <p id="card1-text"><b>Celebrate your special day in style!</b>  We create unforgettable birthday parties with personalized themes, stunning décor, and seamless planning. Let us make your birthday truly magical!</p>
       
    </div>
    <div id="card1-footer">
      <small id="card1-update">Last updated 3 mins ago</small> 
      
    </div>
  </div>

  <div id="card2">
    <img src="Images/png4.jpg" id="card2-img" alt="..." style="height:265px;">
    <div id="card2-body">
      <h5 id="card2-title">Weddings</h5>
      <p id="card2-text"><b>Make your dream wedding a reality!</b> We specialize in crafting elegant, personalized weddings with flawless planning and breathtaking décor. Let us create memories that last a lifetime! </p>
    </div>
    <div id="card2-footer">
      <small id="card2-update">Last updated 3 mins ago</small>
    </div>
  </div>

  <div id="card3">
    <img src="Images/png13.jpg" id="card3-img" alt="..." style="height:265px;">
    <div id="card3-body">
      <h5 id="card3-title">Get Together</h5>
      <p id="card3-text">  <b>Bringing people together, beautifully!</b>  We design memorable get-togethers with customized themes, seamless coordination, and delightful experiences. Let us make your gathering unforgettable!</p>
  
    </div>
    <div id="card3-footer">
      <small id="card3-update">Last updated 3 mins ago</small>
    </div>
  </div>
</div>

    <div id="count" style="height:350px;display:flex;flex-direction:row;background-color:silver;">
          <div class="count-plus" id="count-item-1">

            <h1 ><i class="fa-solid fa-star"></i></h1>
          <h2  style="font-size:25px;"> Events</h2>
          </div>
         <div class="count-plus" id="count-item-2">
             <h1 ><i class="fa-solid fa-circle-check"></i></h1>
             <h2  style="font-size:25px;">  Handled</h2>
              
          </div>
         <div class="count-plus" id="count-item-3">
               <h1 ><i class="fa-solid fa-circle-user"></i></h1>
              <h2  style="font-size:25px;"> Employee</h2>
          </div>
         <div class="count-plus" id="count-item-4">        
             <h1 ><i class="fa-solid fa-code-branch"></i></h1>
              <h2 style="font-size:25px;"> Branches</h2>
          </div>
    </div>
    <script>
        // The Slideshow class.
        class Slideshow {
            constructor(el) {

                this.DOM = { el: el };

                this.config = {
                    slideshow: {
                        delay: 3000,
                        pagination: {
                            duration: 3,
                        }
                    }
                };

                // Set the slideshow
                this.init();

            }
            init() {

                var self = this;

                // Charmed title
                this.DOM.slideTitle = this.DOM.el.querySelectorAll('.slide-title');
                this.DOM.slideTitle.forEach((slideTitle) => {
                    charming(slideTitle);
                });

                // Set the slider
                this.slideshow = new Swiper(this.DOM.el, {

                    loop: true,
                    autoplay: {
                        delay: this.config.slideshow.delay,
                        disableOnInteraction: false,
                    },
                    speed: 500,
                    preloadImages: true,
                    updateOnImagesReady: true,

                    // lazy: true,
                    // preloadImages: false,

                    pagination: {
                        el: '.slideshow-pagination',
                        clickable: true,
                        bulletClass: 'slideshow-pagination-item',
                        bulletActiveClass: 'active',
                        clickableClass: 'slideshow-pagination-clickable',
                        modifierClass: 'slideshow-pagination-',
                        renderBullet: function (index, className) {

                            var slideIndex = index,
                                number = (index <= 8) ? '0' + (slideIndex + 1) : (slideIndex + 1);

                            var paginationItem = '<span class="slideshow-pagination-item">';
                            paginationItem += '<span class="pagination-number">' + number + '</span>';
                            paginationItem = (index <= 8) ? paginationItem + '<span class="pagination-separator"><span class="pagination-separator-loader"></span></span>' : paginationItem;
                            paginationItem += '</span>';

                            return paginationItem;

                        },
                    },

                    // Navigation arrows
                    navigation: {
                        nextEl: '.slideshow-navigation-button.next',
                        prevEl: '.slideshow-navigation-button.prev',
                    },

                    // And if we need scrollbar
                    scrollbar: {
                        el: '.swiper-scrollbar',
                    },

                    on: {
                        init: function () {
                            self.animate('next');
                        },
                    }

                });

                // Init/Bind events.
                this.initEvents();

            }
            initEvents() {

                this.slideshow.on('paginationUpdate', (swiper, paginationEl) => this.animatePagination(swiper, paginationEl));
                //this.slideshow.on('paginationRender', (swiper, paginationEl) => this.animatePagination());

                this.slideshow.on('slideNextTransitionStart', () => this.animate('next'));

                this.slideshow.on('slidePrevTransitionStart', () => this.animate('prev'));

            }
            animate(direction = 'next') {

                // Get the active slide
                this.DOM.activeSlide = this.DOM.el.querySelector('.swiper-slide-active'),
                    this.DOM.activeSlideImg = this.DOM.activeSlide.querySelector('.slide-image'),
                    this.DOM.activeSlideTitle = this.DOM.activeSlide.querySelector('.slide-title'),
                    this.DOM.activeSlideTitleLetters = this.DOM.activeSlideTitle.querySelectorAll('span');

                // Reverse if prev  
                this.DOM.activeSlideTitleLetters = direction === "next" ? this.DOM.activeSlideTitleLetters : [].slice.call(this.DOM.activeSlideTitleLetters).reverse();

                // Get old slide
                this.DOM.oldSlide = direction === "next" ? this.DOM.el.querySelector('.swiper-slide-prev') : this.DOM.el.querySelector('.swiper-slide-next');
                if (this.DOM.oldSlide) {
                    // Get parts
                    this.DOM.oldSlideTitle = this.DOM.oldSlide.querySelector('.slide-title'),
                        this.DOM.oldSlideTitleLetters = this.DOM.oldSlideTitle.querySelectorAll('span');
                    // Animate
                    this.DOM.oldSlideTitleLetters.forEach((letter, pos) => {
                        TweenMax.to(letter, .3, {
                            ease: Quart.easeIn,
                            delay: (this.DOM.oldSlideTitleLetters.length - pos - 1) * .04,
                            y: '50%',
                            opacity: 0
                        });
                    });
                }

                // Animate title
                this.DOM.activeSlideTitleLetters.forEach((letter, pos) => {
                    TweenMax.to(letter, .6, {
                        ease: Back.easeOut,
                        delay: pos * .05,
                        startAt: { y: '50%', opacity: 0 },
                        y: '0%',
                        opacity: 1
                    });
                });

                // Animate background
                TweenMax.to(this.DOM.activeSlideImg, 1.5, {
                    ease: Expo.easeOut,
                    startAt: { x: direction === 'next' ? 200 : -200 },
                    x: 0,
                });

                //this.animatePagination()

            }
            animatePagination(swiper, paginationEl) {

                // Animate pagination
                this.DOM.paginationItemsLoader = paginationEl.querySelectorAll('.pagination-separator-loader');
                this.DOM.activePaginationItem = paginationEl.querySelector('.slideshow-pagination-item.active');
                this.DOM.activePaginationItemLoader = this.DOM.activePaginationItem.querySelector('.pagination-separator-loader');

                console.log(swiper.pagination);
                // console.log(swiper.activeIndex);

                // Reset and animate
                TweenMax.set(this.DOM.paginationItemsLoader, { scaleX: 0 });
                TweenMax.to(this.DOM.activePaginationItemLoader, this.config.slideshow.pagination.duration, {
                    startAt: { scaleX: 0 },
                    scaleX: 1,
                });


            }

        }

        const slideshow = new Slideshow(document.querySelector('.slideshow'));

</script>
</asp:Content>
