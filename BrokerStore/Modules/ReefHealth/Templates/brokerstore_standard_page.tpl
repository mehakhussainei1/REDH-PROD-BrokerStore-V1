<style>
.home-banner-custom {
  position: relative;
  z-index: 1;

  
  img {
    width: 100%;
  }

  .affordable-custom {
  position: absolute;
  top: 25%;
  left: 17%;
  z-index: 2; 
}

  .title-custom-affordable {
    color: #fff;
    font-weight: 900;
    font-size: 35px;
  }

  p {
    color: #fff;
    padding: 4px 0;
    font-size: 20px;
  }

  .btn-area-custom-affordable {
    margin-top: 10px;
  }

  .enroll-custom,
  .contact-custom {
    padding: 15px 40px;
    font-size: 16px;
    font-weight: bold;
    border-radius: 100px;
    cursor: pointer;
    display: inline-block;
  }

  .enroll-custom {
    color: white;
    background-color: #F78D28;
  }

  .contact-custom {
    background-color: white;
    color: #F78D28;
    margin-left: 25px;
    border: 3px solid #F78D28;
  }
}
.enroll-now-custom {
  padding: 15px 40px;
  font-size: 16px;
  font-weight: bold;
  border-radius: 100px;
  cursor: pointer;
  display: inline-block;
  color: white;
  background-color: #F78D28;
  text-decoration: none;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: #e37e1f;
  }
}
/* Utility visibility classes */
.desktop-only {
  display: block !important;
}

.mobile-only {
  display: none !important;
}

/* Switch visibility on smaller screens */
@media (max-width: 768px) {
  .desktop-only {
    display: none !important;
  }
  .mobile-only {
    display: block !important;
  }
}



/* ------------------ MOBILE HERO FIX ------------------ */
@media (max-width: 768px) {

  .home-banner-custom {
    position: relative;
    background: #0072CE;
    height: 100%;
    padding-top: 150px;
  }

  /* Keep image same */
  .home-banner-custom img {
    width: 100%;
    height: auto;
    display: block;
  }

  /* Title section slightly lower */
  .home-banner-custom .affordable-custom {
    position: absolute;
    top: 10%; 
    left: 50%;
    transform: translateX(-50%); 
    text-align: center;
    z-index: 2;
    width: 100%;
    padding: 0 20px;
  }

  /* Buttons at the bottom */
  .home-banner-custom .btn-area-custom-affordable {
    position: absolute;
    top: 350px;
    left: 50%;
    transform: translateX(-50%);
    z-index: 3;
    display: flex;
    flex-direction: row;
    justify-content: center;
    gap: 10px;
    width: 100%;
  }

  /* Buttons look */
  .home-banner-custom .enroll-custom,
  .home-banner-custom .contact-custom {
    padding: 12px 28px;
    font-size: 15px;
    border-radius: 50px;
  }

  .home-banner-custom .title-custom-affordable {
    font-size: 25px;
    line-height: 1.3;
    color: #fff;
    font-weight: 900;
  }
}

/* Extra small phones */
@media (max-width: 480px) {
  .home-banner-custom .title-custom-affordable { font-size: 22px; font-weight: 900; }
}



/* --------------------------------------------------
   HOME SECTION CUSTOM (Plans + Dropdown)
-------------------------------------------------- */
.home-section-custom-wrapper {
  background-color: #fff;
  padding: 40px;
  margin-top: -8px;
}
.home-section-flex {
  display: flex;
  justify-content: center;
  align-items: flex-start;
  gap: 40px;
  flex-wrap: nowrap; /* Prevents the cards from dropping down */
}
.home-section-custom {
  background-color: white;
  max-width: 1280px;
  margin: 0 auto;
  padding: 30px 50px;
  font-family: 'Montserrat', sans-serif;

  .main-heading {
    text-align: center;
    font-weight: 800;
    font-size: 30px;
    color: #0072ce;
    line-height: 1.4;
    margin-bottom: 15px;

    @media (min-width: 768px) {
      font-size: 34px;
    }
  }

  .sub-heading {
    text-align: center;
    font-size: 16px;
    line-height: 1.6;
    color: #555;
    max-width: 780px;
    margin: 0 auto 70px auto;
  }

  .title-custom {
    color: #0375C9;
    font-weight: 900;
    text-align: center;
  }

  .description-custom,
  .description-custom-2 {
    text-align: center;
    padding: 10px 0 25px 0;
  }
}

/* --------------------------------------------------
   LEFT PANEL (Dropdowns + Button)
-------------------------------------------------- */
.custom-child-1 {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 5px;
  font-family: 'Montserrat', sans-serif;
  flex: 0 0 300px;
  margin-top: 40px; 

}

.dropdown-section {
  text-align: center;
  margin-bottom: 8px;

  &:last-child {
    margin-bottom: 0;
  }

  .label-custom {
    font-size: 16px;
    font-weight: 600;
    color: #000;
    margin-bottom: 5px;
  }
}

.select-custom {
  width: 270px;
  border: 2px solid #A8A8A8;
  border-radius: 50px;
  padding: 10px 20px;
  font-weight: 700;
  color: #0375C9;
  font-size: 16px;
  text-align: center;
  background: #fff
    url("data:image/svg+xml;utf8,<svg fill='%23000000' height='16' viewBox='0 0 24 24' width='16' xmlns='http://www.w3.org/2000/svg'><path d='M7 10l5 5 5-5z'/></svg>")
    no-repeat right 15px center / 18px;
  cursor: pointer;
  transition: all 0.2s ease;
  appearance: none;

  &:focus {
    outline: none;
    border-color: #0375C9;
    box-shadow: 0 0 0 2px rgba(3, 117, 201, 0.15);
  }

  option {
    background: #fff;
    color: #000;
    font-weight: 500;
    padding: 10px;

    &:checked,
    &:hover {
      background-color: #0375C9;
      color: #fff;
    }
  }
}

.benefit-summary-btn {
  width: 270px;
  padding: 12px 0;
  border: 2px solid #F78D28;
  border-radius: 50px;
  background: #fff;
  color: #F78D28;
  font-weight: 800;
  font-size: 16px;
  cursor: pointer;
  transition: all 0.2s ease;
  margin-top: 60px;

  &:hover {
    background-color: #F78D28;
    color: #fff;
  }
}

/* --------------------------------------------------
   PLAN CARD STYLING (3 Cards)
-------------------------------------------------- */
.home-custom-btn-area {
  display: flex;
  justify-content: center;
  align-items: stretch;
  gap: 30px;
  flex: 1;
  flex-wrap: nowrap;

}

.plan-card {
  flex: 1 1 310px;
  max-width: 310px;
  min-width: 280px;
  background: #fff;
  border-radius: 16px;
  padding: 30px 25px;
  text-align: center;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  font-family: 'Montserrat', sans-serif;
 

  .plan-title {
    font-size: 25spx;
    font-weight: 800;
    color: #000;
    line-height: 1.4;
    min-height: 60px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 10px;

    sup {
      font-size: 11px;
    }
  }

  .plan-description {
    font-size: 18px;
    color: #555;
    line-height: 1.6;
    min-height: 80px;
    margin-bottom: 10px;
  }

  .price-wrapper {
    margin-top: auto;

    .plan-price {
      font-size: 40px;
      color: #0072CE;
      font-weight: 900;
      margin: 0;

      sup {
        font-size: 22px;
        vertical-align: baseline;
        top: -0.3em;
        position: relative;
        margin-right: 2px;
      }
    }

    .plan-period {
      color: #999;
      font-size: 14px;
      margin-bottom: 25px;
    }
  }

  .plan-btn {
    background-color: #F78D28;
    color: #fff;
    font-weight: 700;
    padding: 14px 35px;
    border-radius: 50px;
    text-decoration: none;
    font-size: 15px;
    margin-top: auto;
    transition: background-color 0.3s ease;

    &:hover {
      background-color: #e37e1f;
    }
  }
}

/* Responsive layout */
@media (max-width: 992px) {
  .home-custom-btn-area {
    flex-direction: column;
    align-items: center;
  }

  .home-banner-custom p {
    display: none;
  }

  .home-banner-custom .btn-area-custom-affordable {
    margin-top: 45px !important;
    padding-left: 9%;
  }
  .home-banner-custom .title-custom-affordable {
        font-size: 26px !important;
    }

  .plan-card {
    max-width: 100%;
  }
}

@media (max-width: 1550px) {
  .home-banner-custom .affordable-custom {
    top: 18%;
    left: 12%;
    width: 50%;
  }
}

@media (max-width: 1268px) {
  .home-banner-custom .affordable-custom {
    top: 16%;
    left: 10%;
    width: 50%;
  }

  .home-banner-custom .title-custom-affordable {
    font-size: 23px;
  }

  .home-banner-custom p {
    font-size: 17px;
  }

  .enroll-now-custom {
    padding: 15px 30px;
    font-size: 15px;
  }

  .home-banner-custom .enroll-custom,
  .home-banner-custom .contact-custom {
    padding: 12px 30px;
    font-size: 15px;
  }

  .home-banner-custom .btn-area-custom-affordable {
    margin-top: 5px;
  }
}

@media (max-width: 768px) {
    .home-banner-custom .affordable-custom {
        top: 5%;
        left: 50%;
        width: 100%;
    }
        .home-banner-custom .btn-area-custom-affordable {
        margin-top: 0px !important;
        padding-left: 0%;
    }
}

@media screen and (min-width: 993px) and (max-width: 1268px)  {
  .home-custom-btn-area {
    gap: 0px;
  }

  .plan-card {
    min-width: 230px;
    padding: 60px 15px;
  }

  .plan-card .plan-title {
    font-size: 15px !important;
  }

  .plan-card .plan-description {
    font-size: 13px;
    margin-bottom: 0px;

  }

  .plan-card .price-wrapper .plan-price {
    font-size: 25px;
  }

  .plan-card .price-wrapper .plan-period {
    font-size: 12px;
  }
  .dropdown-section .label-custom {
    font-size: 14px;
}
.select-custom {
    width: 230px;
}
.benefit-summary-btn {
    width: 230px;
    margin-top: 25px;
}
.custom-child-1 {
    margin-top: 80px;
}
  
}



</style>

{{#if validVendor}}
<div class="home-full-with">

    <div data-cms-area="home_cms_area_2" data-cms-area-filters="path"></div>

    <!-- Custom Content -->

   <div class="home-banner-custom">

  <div class="affordable-custom">
    <!-- Desktop title -->
    <h1 class="title-custom-affordable desktop-only">Affordable Healthcare For You and Your Family</h1>

    <!-- Mobile title (split into 2 lines) -->
    <div class="mobile-only">
      <h1 class="title-custom-affordable">Affordable Healthcare For You</h1>
      <h1 class="title-custom-affordable">and Your Family</h1>
    </div>

    <!-- Description: only show on desktop -->
    <div class="desktop-only">
      <p>Individuals and their families have access to simple and</p>
      <p>affordable medical plans that feature $0 for routine primary</p>
      <p>care and low out-of-pocket for hospitalization</p>
    </div>

    <div class="btn-area-custom-affordable">
     
      <a target="_blank" href="https://enroll.redirecthealth.com/sca-dev-2024-2-0/checkout.ssp?is=login&login=T&origin=home&origin_hash=add-member#login-register" class="enroll-now-custom">Enroll Now</a>  

      <!-- {{#if isloggedin}}
      <a href="add-member" class="enroll-now-custom">Enroll Now Abhi</a>
      {{else}}
      <a target="_blank" class="enroll-now-custom enroll-now-custom-logout">Enroll Now Abhi</a>
      {{/if}} -->
      <button class="contact-custom">Contact Us</button>
    </div>
    
  </div>

  <!-- Desktop image -->
  <img class="Desktop desktop-only" src="{{getThemeAssetsPathWithDefault 'img/home-banner.jpg'}}" alt="Family Healthcare">

  <!-- Mobile image -->
  <img class="Mobile mobile-only" src="{{getThemeAssetsPathWithDefault 'img/home-banner-mob.png'}}" alt="Family Healthcare">

</div>

    <div class="home-section-custom-wrapper">
        <div class="home-section-custom">
            <h2 class="main-heading">
                Your Health, Your Way: <br>
                <span>Choose a Healthcare Plan That Fits You!</span>
            </h2>
            <p class="sub-heading">
                Discover iEverydayCARE<sup>&reg;</sup> - the healthcare plan that offers no-cost coverage for your most
                common needs giving you 24/7 access to care with less worry and more support.
            </p>

            <div class="home-custom-btn-area">
                <div class="custom-child-1">
                    <div class="dropdown-section">
                        <h4 class="label-custom">Step 1: Select your age range:</h4>
                        <select class="select-custom">
                            <option>18 to 44</option>
                            <option>45 to 59</option>
                            <option>60 to 64</option>
                        </select>
                    </div>

                    <div class="dropdown-section">
                        <h4 class="label-custom">Step 2: Select your coverage:</h4>
                        <select class="select-custom">
                            <option>Primary Member Only</option>
                            <option>Member + Spouse</option>
                            <option>Member + Child(ren)</option>
                            <option>Family</option>
                        </select>
                    </div>

                    <a target="_blank" href="https://6922554.app.netsuite.com/core/media/media.nl?id=70279&c=6922554&h=v9m21ZwBi3YMBWzryKdbUr7YYo2ol6z67r5WOP2GqIKAQobM&_xt=.pdf">
                      <button class="benefit-summary-btn">Benefit Summary</button>
                    </a>
                </div>

                <div class="custom-child-2 plan-card">
                    <h2 class="plan-title">iEverydayCARE<sup>&reg;</sup><br>Routine Care<sup>1,2</sup></h2>
                    <p class="plan-description">
                        $0 routine care, 24/7 virtual visits, mental health, labs, chiropractic
                    </p>
                    <div class="price-wrapper">
                        <h4 class="plan-price"><sup>$</sup>151</h4>
                        <p class="plan-period">per month</p>
                    </div>
                      {{#if isloggedin}}
                      <a href="add-member" class="enroll-now-custom">Enroll Now</a>
                      {{else}}
                      <a target="_blank" href="https://enroll.redirecthealth.com/sca-dev-2024-2-0/checkout.ssp?is=login&login=T&origin=home&origin_hash=add-member#login-register" class="enroll-now-custom enroll-now-custom-logout">Enroll Now</a>
                      {{/if}}
                </div>
                <div class="custom-child-3 plan-card">
                    <h2 class="plan-title">iEverydayCARE<sup>&reg;</sup><br>Routine Care<sup>1,2</sup></h2>
                    <p class="plan-description">
                        $0 routine care, 24/7 virtual visits, mental health, labs, chiropractic
                    </p>

                    <div class="price-wrapper">
                        <h4 class="plan-price"><sup>$</sup>151</h4>
                        <p class="plan-period">per month</p>
                    </div>
                       {{#if isloggedin}}
                      <a href="add-member" class="enroll-now-custom">Enroll Now</a>
                      {{else}}
                      <a target="_blank" href="https://enroll.redirecthealth.com/sca-dev-2024-2-0/checkout.ssp?is=login&login=T&origin=home&origin_hash=add-member#login-register" class="enroll-now-custom enroll-now-custom-logout">Enroll Now</a>
                      {{/if}}

                </div>
                <div class="custom-child-4 plan-card">
                    <h2 class="plan-title">iEverydayCARE<sup>&reg;</sup><br>Routine Care<sup>1,2</sup></h2>
                    <p class="plan-description">
                        $0 routine care, 24/7 virtual visits, mental health, labs, chiropractic
                    </p>
                    <div class="price-wrapper">
                        <h4 class="plan-price"><sup>$</sup>151</h4>
                        <p class="plan-period">per month</p>
                    </div>

                      {{#if isloggedin}}
                      <a href="add-member" class="enroll-now-custom">Enroll Now</a>
                      {{else}}
                      <a target="_blank" href="https://enroll.redirecthealth.com/sca-dev-2024-2-0/checkout.ssp?is=login&login=T&origin=home&origin_hash=add-member#login-register" class="enroll-now-custom enroll-now-custom-logout">Enroll Now</a>
                      {{/if}}                    
                </div>
            </div>

        </div>
    </div>
</div>
<!-- Custom Content -->

<div class="home-slider-container" style="display: none;">

    <div class="home-image-slider">
        <ul data-slider class="home-image-slider-list">
            {{#each carouselImages}}
            <li>
                <div class="home-slide-main-container">
                    <div class="home-slide-image-container">
                        <img src="{{resizeImage this ../imageHomeSize}}" alt="" />
                    </div>

                    <div class="home-slide-caption">
                        <h2 class="home-slide-caption-title">SAMPLE HEADLINE</h2>
                        <p>Example descriptive text displayed on multiple lines.</p>
                        <div class="home-slide-caption-button-container">
                            <a href="/search" class="home-slide-caption-button">Shop Now</a>
                        </div>
                    </div>
                </div>
            </li>
            {{else}}
            <li>
                <div class="home-slide-main-container">
                    <div class="home-slide-image-container">
                        <img src="{{getThemeAssetsPath (resizeImage 'img/carousel-home-1.png' ../imageHomeSize)}}"
                            alt="" />
                    </div>

                    <div class="home-slide-caption">
                        <h2 class="home-slide-caption-title">Hello REDH</h2>
                        <p>Example descriptive text displayed on multiple lines.</p>
                        <div class="home-slide-caption-button-container">
                            <a href="/search" class="home-slide-caption-button">Shop Now</a>
                        </div>
                    </div>
                </div>
            </li>
            <li>
                <div class="home-slide-main-container">
                    <div class="home-slide-image-container">
                        <img src="{{getThemeAssetsPath (resizeImage 'img/carousel-home-2.png' ../imageHomeSize)}}"
                            alt="" />
                    </div>

                    <div class="home-slide-caption">
                        <h2 class="home-slide-caption-title">SAMPLE HEADLINE</h2>
                        <p>Example descriptive text displayed on multiple lines.</p>
                        <div class="home-slide-caption-button-container">
                            <a href="/search" class="home-slide-caption-button">Shop Now</a>
                        </div>
                    </div>
                </div>
            </li>
            <li>
                <div class="home-slide-main-container">
                    <div class="home-slide-image-container">
                        <img src="{{getThemeAssetsPath (resizeImage 'img/carousel-home-3.png' ../imageHomeSize)}}"
                            alt="" />
                    </div>

                    <div class="home-slide-caption">
                        <h2 class="home-slide-caption-title">SAMPLE HEADLINE</h2>
                        <p>Example descriptive text displayed on multiple lines.</p>
                        <div class="home-slide-caption-button-container">
                            <a href="/search" class="home-slide-caption-button">Shop Now</a>
                        </div>
                    </div>
                </div>
            </li>
            {{/each}}
        </ul>
    </div>
</div>

<div data-cms-area="home_cms_area_3" data-cms-area-filters="path"></div>
</div>

<div class="home" style="display: none;">
    <div class="home-banner-top">
        <p class="home-banner-top-message">
            {{translate 'Use promo code <strong>SCADEMO</strong> for <strong>30%</strong> off your purchase'}}
        </p>
    </div>
</div>

<div class="home" style="display: none;">
    <div data-cms-area="home_cms_area_1" data-cms-area-filters="path"></div>

    <div class="home-banner-main">
        {{#each bottomBannerImages}}
        <div class="home-banner-main-cell-nth{{@index}}">
            <div class="home-banner-main-cell-bg">
                <img src="{{resizeImage this ../imageHomeSizeBottom}}" alt="">
                <div class="home-banner-main-cell-text">EXAMPLE TEXT</div>
            </div>
        </div>
        {{else}}
        <div class="home-banner-main-cell-nth0">
            <div class="home-banner-main-cell-bg">
                <img src="{{getThemeAssetsPath (resizeImage 'img/banner-bottom-home-1.png' ../imageHomeSizeBottom)}}"
                    alt="">
                <div class="home-banner-main-cell-text">EXAMPLE TEXT</div>
            </div>
        </div>
        <div class="home-banner-main-cell-nth1">
            <div class="home-banner-main-cell-bg">
                <img src="{{getThemeAssetsPath (resizeImage 'img/banner-bottom-home-2.png' ../imageHomeSizeBottom)}}"
                    alt="">
                <div class="home-banner-main-cell-text">EXAMPLE TEXT</div>
            </div>
        </div>
        <div class="home-banner-main-cell-nth2">
            <div class="home-banner-main-cell-bg">
                <img src="{{getThemeAssetsPath (resizeImage 'img/banner-bottom-home-3.png' ../imageHomeSizeBottom)}}"
                    alt="">
                <div class="home-banner-main-cell-text">EXAMPLE TEXT</div>
            </div>
        </div>
        {{/each}}
    </div>

    <div data-cms-area="home_cms_area_4" data-cms-area-filters="path"></div>

    <div class="home-merchandizing-zone">
        <div data-id="your-merchandising-zone" data-type="merchandising-zone"></div>
    </div>
</div>

{{/if}}
<script>
    (function () {

        const coverageMap = {
            'Primary Member Only': 'EE',
            'Member + Spouse': 'ES',
            'Member + Child(ren)': 'EC',
            'Family': 'EF'
        };

        let allItems = [];

        // Fetch all items once
        fetch('/api/items?fieldset=details&limit=100')
            .then(res => res.json())
            .then(data => {
                allItems = data.items || [];
                updateCards(); // initial update if selects already have values
            })
            .catch(err => console.error('Error fetching items:', err));

        const normalizeAge = text => text?.trim().replace(/\s*to\s*/i, '-') || '';

        function getSelectedValues() {
            const selects = document.querySelectorAll('.select-custom');
            if (!selects.length) return {};
            return {
                age: normalizeAge(selects[0].value),
                coverage: coverageMap[selects[1].value] || ''
            };
        }

        function filterItems() {
            const { age, coverage } = getSelectedValues();
            if (!age || !coverage || !allItems.length) return [];
            return allItems.filter(item =>
                String(item.custitem_ei1_age_band).trim() === age &&
                String(item.custitem_ei1_fam_tier_comp_code).trim() === coverage &&
                (!item.custitem_ei1_broker || String(item.custitem_ei1_broker).trim() === "")
            );
        }

        function updateCards() {
            const filtered = filterItems();

            const cards = document.querySelectorAll('.plan-card');

            // Define custom mapping: card 1 -> item[2], card 2 -> item[1], card 3 -> item[0]
            const indexMap = [2, 1, 0];

            cards.forEach((card, index) => {
                const mappedIndex = indexMap[index]; 
                const item = filtered[mappedIndex];  

                if (item) {
                    const titleEl = card.querySelector('.plan-title');
                    const descEl = card.querySelector('.plan-description');
                    const priceEl = card.querySelector('.plan-price');

                    if (titleEl) titleEl.innerHTML = item.displayname || '';
                    if (descEl) descEl.textContent = item.storedescription || '';
                    if (priceEl) priceEl.innerHTML = `<sup>$</sup>${item.pricelevel5 || ''}`;
                } else {
                    // Clear card if no mapped item available
                    card.querySelector('.plan-title').innerHTML = '';
                    card.querySelector('.plan-description').textContent = '';
                    card.querySelector('.plan-price').innerHTML = '';
                }
            });
        }


        // Listen for dropdown changes
        document.addEventListener('change', e => {
            if (e.target.matches('.select-custom')) {
                updateCards();
            }
        });

    })();
</script>