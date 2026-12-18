<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/LandingPageMaster.master" CodeFile="Pricing.aspx.cs"
    Inherits="NICO_Pricing" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/tailwindcss/1.4.6/tailwind.min.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

        <!-- Add Font Awesome for icons -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <!-- Add AOS for animations -->
        <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
        <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>

        <style>
            @media screen and (max-width: 974px) and (min-width: 958px) {
                .divider {
                    margin-top: 450px !important;
                }
            }

            .btn:hover {
                background-color: #CB6015;
                color: #ffffff;
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(203, 96, 21, 0.3);
                transition: all 0.3s ease;
            }

            .btn-more {
                background-color: #CC5500;
                color: white;
            }

            .btn-more:hover {
                background-color: navy;
                color: white;
            }

            .btn-outline-more {
                background-color: #fff;
                border-radius: 20px;
                border-color: #CC5500;
                color: #CC5500 !important;
                width: 200px;
            }

            .btn-outline-more:hover {
                background-color: navy;
                color: white !important;
                border: none;
            }

            /* Custom styles for redesign */
            .hero-slant {
                background-size: cover;
                background-position: center;
                position: relative;
                overflow: visible !important;
                z-index: 2;
                height: auto !important;
                padding-bottom: 6rem !important;
            }

            .text-shadow {
                text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
            }

            .pricing-section {
                padding: 2rem 0;
            }

            /* COMPACT PRICING CARD STYLES */
            .pricing-item {
                background: white;
                border-radius: 12px;
                padding: 1.25rem;
                height: 100%;
                min-height: 280px;
                transition: all 0.3s ease;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
                position: relative;
                overflow: visible;
                border: 2px solid rgba(204, 85, 0, 0.1);
                display: flex;
                flex-direction: column;
                justify-content: space-between;
            }

            .pricing-item:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
                border-color: rgba(204, 85, 0, 0.3);
            }

            .pricing-item h3 {
                color: #CC5500;
                font-weight: 700;
                margin-bottom: 0.25rem;
                font-size: 1.25rem;
                text-align: center;
                min-height: 3rem;
                display: flex;
                align-items: center;
                justify-content: center;
            }
/* COMPACT PRICING CARD STYLES */
.pricing-col {
    display: flex;
    justify-content: center;
}

.pricing-item {
    background: white;
    border-radius: 12px;
    padding: 1rem;
    height: 100%;
    min-height: 240px; /* REDUCED from 280px */
    max-width: 280px;
    width: 100%;
    transition: all 0.3s ease;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    position: relative;
    overflow: visible;
    border: 2px solid rgba(204, 85, 0, 0.1);
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    margin: 0 auto;
}

.pricing-item:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
    border-color: rgba(204, 85, 0, 0.3);
}

.pricing-item h3 {
    color: #CC5500;
    font-weight: 700;
    margin-bottom: 0.25rem;
    font-size: 1.15rem; /* REDUCED slightly */
    text-align: center;
    min-height: 2.5rem; /* REDUCED from 3rem */
    display: flex;
    align-items: center;
    justify-content: center;
}

.plan-period {
    display: none;
}

.price-container {
    background: linear-gradient(135deg, rgba(204, 85, 0, 0.05) 0%, rgba(203, 96, 21, 0.05) 100%);
    border-radius: 10px;
    padding: 0.5rem; /* REDUCED from 0.75rem */
    margin: 0.5rem 0;
    text-align: center;
    min-height: 60px; /* REDUCED from 70px */
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.price-main {
    font-size: 1.5rem; /* REDUCED from 1.6rem */
    font-weight: 800;
    color: #333;
    line-height: 1;
}

.price-subtext {
    font-size: 0.7rem; /* REDUCED slightly */
    color: #666;
    margin-top: 0.25rem;
    display: none;
}

.features-list {
    flex: 1;
    margin: 0.25rem 0;
    min-height: auto;
}

.features-list li {
    padding: 0.2rem 0; /* REDUCED from 0.25rem */
    border-bottom: 1px solid rgba(0, 0, 0, 0.03);
    font-size: 0.8rem; /* REDUCED slightly */
}

.features-list li:last-child {
    border-bottom: none;
}

.feature-icon {
    color: #CC5500;
    font-size: 0.85rem;
    margin-right: 0.5rem;
    min-width: 18px;
}

.pricing-item .btn-primary {
    background: linear-gradient(135deg, #CC5500 0%, #CB6015 100%);
    border: none;
    border-radius: 25px;
    padding: 0.5rem 1.25rem; /* REDUCED padding */
    font-weight: 600;
    transition: all 0.3s ease;
    width: 100%;
    margin-top: auto;
    font-size: 0.9rem;
}

.pricing-item .btn-primary:hover {
    background: linear-gradient(135deg, #CB6015 0%, navy 100%);
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(203, 96, 21, 0.4);
}

/* FORCE CARDS TO STAY IN ONE ROW */
.pricing-row {
    display: flex;
    flex-wrap: nowrap; /* CHANGED from wrap to nowrap */
    justify-content: center;
    gap: 0.75rem;
}

.pricing-row .pricing-col {
    flex: 0 0 auto; /* PREVENT flex growing/shrinking */
    max-width: 280px;
}

/* Responsive adjustments */
@media (max-width: 1200px) {
    .pricing-item {
        max-width: 240px; /* REDUCED for smaller screens */
        min-height: 240px;
    }
    
    .pricing-row {
        gap: 0.5rem;
    }
}

@media (max-width: 992px) {
    .pricing-row {
        flex-wrap: wrap; /* ALLOW wrapping on tablets */
    }
    
    .pricing-row .pricing-col {
        flex: 0 0 calc(50% - 0.5rem); /* Two per row on tablets */
        max-width: none;
    }
}

@media (max-width: 768px) {
    .pricing-item {
        margin-bottom: 1.5rem;
        min-height: 280px; /* Slightly taller on mobile for readability */
        padding: 1.25rem;
        max-width: 100%;
    }
    
    .pricing-row {
        flex-wrap: wrap; /* Stack on mobile */
    }
    
    .pricing-row .pricing-col {
        flex: 0 0 100%; /* Full width on mobile */
    }
    
    .plan-toggle-btn {
        padding: 8px 20px;
        min-width: 110px;
        font-size: 0.85rem;
    }
    
    .toggle-slider {
        width: 110px;
    }
    
    .price-main {
        font-size: 1.75rem;
    }
    
    .features-list li {
        font-size: 0.85rem;
    }
}

            .plan-period {
                display: none;
            }

            .price-container {
                background: linear-gradient(135deg, rgba(204, 85, 0, 0.05) 0%, rgba(203, 96, 21, 0.05) 100%);
                border-radius: 10px;
                padding: 0.75rem;
                margin: 0.5rem 0;
                text-align: center;
                min-height: 70px;
                display: flex;
                flex-direction: column;
                justify-content: center;
            }

            .price-main {
                font-size: 1.6rem;
                font-weight: 800;
                color: #333;
                line-height: 1;
            }

            .price-subtext {
                font-size: 0.75rem;
                color: #666;
                margin-top: 0.25rem;
                display: none;
            }

            .features-list {
                flex: 1;
                margin: 0.25rem 0;
                min-height: auto;
            }

            .features-list li {
                padding: 0.25rem 0;
                border-bottom: 1px solid rgba(0, 0, 0, 0.03);
                font-size: 0.85rem;
            }

            .features-list li:last-child {
                border-bottom: none;
            }

            .feature-icon {
                color: #CC5500;
                font-size: 0.9rem;
                margin-right: 0.5rem;
                min-width: 18px;
            }

            .pricing-item .btn-primary {
                background: linear-gradient(135deg, #CC5500 0%, #CB6015 100%);
                border: none;
                border-radius: 25px;
                padding: 0.6rem 1.5rem;
                font-weight: 600;
                transition: all 0.3s ease;
                width: 100%;
                margin-top: auto;
                font-size: 0.95rem;
            }

            .pricing-item .btn-primary:hover {
                background: linear-gradient(135deg, #CB6015 0%, navy 100%);
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(203, 96, 21, 0.4);
            }

            /* Redesigned toggle switch */
            .toggle-container {
                display: flex;
                justify-content: center;
                align-items: center;
                margin: 1.5rem 0;
            }

            .plan-toggle {
                display: flex;
                background: rgba(255, 255, 255, 0.2);
                border-radius: 50px;
                padding: 4px;
                position: relative;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
                border: 2px solid rgba(255, 255, 255, 0.3);
            }

            .plan-toggle-btn {
                padding: 7px 18px;
                font-weight: 600;
                cursor: pointer;
                z-index: 1;
                transition: color 0.3s ease;
                color: rgba(255, 255, 255, 0.8);
                border-radius: 40px;
                position: relative;
                text-align: center;
                min-width: 130px;
                font-size: 0.95rem;
            }

            .plan-toggle-btn.active {
                color: #CC5500;
            }

            .toggle-slider {
                position: absolute;
                top: 4px;
                left: 4px;
                height: calc(100% - 8px);
                width: 130px;
                background-color: white;
                border-radius: 40px;
                transition: transform 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
                box-shadow: 0 3px 8px rgba(0, 0, 0, 0.15);
            }

            /* Plan badge */
            .plan-badge {
                position: absolute;
                top: 15px;
                right: 15px;
                background: #CC5500;
                color: white;
                padding: 4px 12px;
                font-size: 0.75rem;
                font-weight: 600;
                border-radius: 15px;
                transform: rotate(5deg);
                box-shadow: 0 3px 8px rgba(204, 85, 0, 0.3);
                z-index: 10;
            }

            /* Features section styling */
            .feature-card {
                transition: all 0.3s ease;
                border: none;
                border-radius: 12px;
                overflow: hidden;
                height: 100%;
            }

            .feature-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            }

            /* Testimonial styling */
            .testimonial-item {
                background: white;
                border-radius: 12px;
                padding: 1.5rem;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
                transition: all 0.3s ease;
            }

            .testimonial-item:hover {
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            }

            /* Smooth transitions for plan switching */
            .plan-content {
                transition: opacity 0.4s ease, transform 0.4s ease;
            }

            .plan-content.hidden {
                opacity: 0;
                transform: translateY(20px);
                display: none !important;
            }

            .plan-content.visible {
                opacity: 1;
                transform: translateY(0);
                display: block !important;
            }

            /* Animation for price cards */
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .price-card {
                animation: fadeInUp 0.4s ease forwards;
            }

            /* Responsive adjustments */
            @media (max-width: 768px) {
                .pricing-item {
                    margin-bottom: 1.5rem;
                    min-height: 380px;
                    padding: 1.25rem;
                }

                .plan-toggle-btn {
                    padding: 8px 20px;
                    min-width: 110px;
                    font-size: 0.85rem;
                }

                .toggle-slider {
                    width: 110px;
                }

                .price-main {
                    font-size: 1.75rem;
                }

                .features-list li {
                    font-size: 0.85rem;
                }
            }

            .pricing-row {
                display: flex;
                flex-wrap: wrap;
            }

            .pricing-col {
                display: flex;
            }

            /* Partner/Logo Cards - New Section */
            .partners-section {
                padding-bottom: 4rem;
                background-color: transparent;
                margin-top: 2rem;
            }

            .partner-card {
                background: white;
                border-radius: 12px;
                padding: 1.5rem;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 140px;
                box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
                transition: transform 0.3s ease, box-shadow 0.3s ease;
                margin-bottom: 1rem;
            }

            .partner-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            }

            .partner-logo {
                max-width: 100%;
                max-height: 100%;
                object-fit: contain;
                transition: filter 0.3s ease;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="navbarContent" runat="server">
        <!-- Menu bar remains unchanged as requested -->
        <ul class="js-clone-nav d-none d-lg-inline-block text-left site-menu">
            <li class="active"><a class="font-weight-bolder text-dark" href="NICO_LandingPage.aspx">Home</a></li>
            <li><a href="AboutUs.aspx" class="font-weight-bolder text-dark">About Us</a></li>
            <li><a href="Pricing.aspx" class="font-weight-bolder text-dark">Pricing</a></li>
            <li><a href="blogPage.aspx" class="font-weight-bolder text-dark">Blogs</a></li>
        </ul>

        <ul class="js-clone-nav d-none d-lg-inline-block text-left site-menu float-right menu-absolute"
            style="margin-right: 10px;">
            <li class=""><a href="NICO_LoginPage.aspx" class="btn btn-more btn-sm font-weight-bolder text-white"
                    style="width:200px; border-radius: 20px;">Login</a></li>
            <li class=""><a href="SignUp_New.aspx" class="btn btn-outline-more btn-sm font-weight-bolder"
                    target="_blank">Start Plan</a></li>
        </ul>
    </asp:Content>

    <asp:Content ID="Content3" ContentPlaceHolderID="Body" runat="server">
        <div class="hero-slant overlay" data-stellar-background-ratio="0.5"
            style="background-image: url('NICO_Assets/images/PricingPage/paymentWave.svg'); padding-bottom: 1.5rem">
            <div class="pricing-section" style="z-index: 2;position: relative;">
                <div class="container">
                    <div class="section-title text-center mb-4" data-aos="fade-up" data-aos-delay="0">
                        <h1 class="heading mt-4 mb-2 text-white text-shadow" style="font-size: 2.2rem;">Your NICO Score
                            From NICO CredScore</h1>
                        <p class="mb-4 text-center subHeading text-white text-shadow"
                            style="font-size: 1.1rem; max-width: 800px; margin: 0 auto; line-height: 1.5;">We are
                            preferred by the most credible lenders, making sure that those who they loan monies to have
                            credit scores that don't pose any risks to their business.
                        </p>

                        <!-- Redesigned toggle -->
                        <div class="toggle-container">
                            <div class="plan-toggle" id="planToggle">
                                <div class="toggle-slider" id="toggleSlider"></div>
                                <div class="plan-toggle-btn active" data-plan="personal">
                                    <i class="fas fa-user mr-2"></i> Personal
                                </div>
                                <div class="plan-toggle-btn" data-plan="business">
                                    <i class="fas fa-briefcase mr-2"></i> Business
                                </div>
                            </div>
                        </div>
                        <p class="text-white text-shadow mt-2" style="font-size: 0.95rem;">Switch between Personal &
                            Business plans with a click</p>
                    </div>

                    <!-- Personal Plans (Visible by default) -->
                    <div class="plan-content visible" id="personalPlans">
                        <div class="row pricing-row justify-content-center">
                            
                            <div class="col-12 col-md-6 col-lg-3 pricing-col mb-4" data-aos="fade-up" data-aos-delay="0">
                                <div class="pricing-item price-card h-100">
                                    <h3>One Off Billing</h3>
                                    <div class="price-container">
                                        <div class="price-main">&#8358;6,000</div>
                                        <div class="price-subtext" style="display: block;">
                                            One-Off Plan - For One Use Only
                                        </div>
                                    </div>
                                    <ul class="list-unstyled features-list">
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span class="font-weight-bold">Generate 1 Report</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Instant Credit Score</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Quick Overview</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Download Report History</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Support</span>
                                        </li>
                                    </ul>
                                    <div class="mt-auto pt-3">
                                        <a href="NICO_LoginPage.aspx" class="btn btn-primary" style="width: 100%; border-radius: 8px; font-weight: 600;">Select</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-12 col-md-6 col-lg-3 pricing-col mb-4" data-aos="fade-up" data-aos-delay="100">
                                <div class="pricing-item price-card h-100">
                                    <h3>Basic</h3>
                                    <div class="price-container">
                                        <div class="price-main">&#8358;8,000</div>
                                        <div class="price-subtext" style="display: block;">
                                            1 Months
                                        </div>
                                    </div>
                                    <ul class="list-unstyled features-list">
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon" style="color:green;"></i>
                                            <span>7 days free</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span class="font-weight-bold">Consumer Report</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Credit Score</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Trace Footprint</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Basic Overview</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Instant Access</span>
                                        </li>
                                    </ul>
                                    <div class="mt-auto pt-3">
                                        <a href="NICO_LoginPage.aspx" class="btn btn-primary" style="width: 100%; border-radius: 8px; font-weight: 600;">Select</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-12 col-md-6 col-lg-3 pricing-col mb-4" data-aos="fade-up" data-aos-delay="200">
                                <div class="pricing-item price-card h-100">
                                    <h3>Classic</h3>
                                    <div class="price-container">
                                        <div class="price-main">&#8358;21,000</div>
                                        <div class="price-subtext" style="display: block;">
                                            6 Months
                                        </div>
                                    </div>
                                    <ul class="list-unstyled features-list">
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon" style="color:green;"></i>
                                            <span>7 days free</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span class="font-weight-bold">Prime Indicators</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Comprehensive History</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Snap Check</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Cheque Screening</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Downloadable PDF</span>
                                        </li>
                                    </ul>
                                    <div class="mt-auto pt-3">
                                        <a href="NICO_LoginPage.aspx" class="btn btn-primary" style="width: 100%; border-radius: 8px; font-weight: 600;">Select</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-12 col-md-6 col-lg-3 pricing-col mb-4" data-aos="fade-up" data-aos-delay="300">
                                <div class="pricing-item price-card h-100">
                                    <h3>Premium</h3>
                                    <div class="price-container">
                                        <div class="price-main">&#8358;42,000</div>
                                        <div class="price-subtext" style="display: block;">
                                            12 Months
                                        </div>
                                    </div>
                                    <ul class="list-unstyled features-list">
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon" style="color:green;"></i>
                                            <span>7 days free</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span class="font-weight-bold">X-Score Analysis</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Detailed Consumer Data</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Verification Report</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Consumer Detailed Report</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Premium Support</span>
                                        </li>
                                    </ul>
                                    <div class="mt-auto pt-3">
                                        <a href="NICO_LoginPage.aspx" class="btn btn-primary" style="width: 100%; border-radius: 8px; font-weight: 600;">Select</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Business Plans (Hidden by default) -->
                    <div class="plan-content hidden" id="businessPlans">
                        <div class="row pricing-row justify-content-center">
                            
                            <!-- Card 1 -->
                            <div class="col-12 col-md-6 col-lg-3 pricing-col mb-4" data-aos="fade-up" data-aos-delay="0">
                                <div class="pricing-item price-card">
                                    <h3>Commercial Basic Report</h3>
                                    <div class="price-container">
                                        <div class="price-main">&#8358;5,000</div>
                                    </div>
                                    <ul class="list-unstyled features-list">
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span class="font-weight-bold">Basic Commercial Data</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Quick Verification</span>
                                        </li>
                                    </ul>
                                    <div class="mt-auto pt-2">
                                        <a href="NICO_LoginPage.aspx" class="btn btn-primary">Get Started</a>
                                    </div>
                                </div>
                            </div>

                            <!-- Card 2 -->
                            <div class="col-12 col-md-6 col-lg-3 pricing-col mb-4" data-aos="fade-up" data-aos-delay="100">
                                <div class="pricing-item price-card">
                                    <h3>Commercial Detailed Report</h3>
                                    <div class="price-container">
                                        <div class="price-main">&#8358;10,000</div>
                                    </div>
                                    <ul class="list-unstyled features-list">
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span class="font-weight-bold">Detailed Commercial Data</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Comprehensive Analysis</span>
                                        </li>
                                    </ul>
                                    <div class="mt-auto pt-2">
                                        <a href="NICO_LoginPage.aspx" class="btn btn-primary">Get Started</a>
                                    </div>
                                </div>
                            </div>

                            <!-- Card 3 -->
                            <div class="col-12 col-md-6 col-lg-3 pricing-col mb-4" data-aos="fade-up" data-aos-delay="200">
                                <div class="pricing-item price-card">
                                    <h3>Directorship Report</h3>
                                    <div class="price-container">
                                        <div class="price-main" style="font-size: 1.4rem;">Custom Pricing</div>
                                    </div>
                                    <ul class="list-unstyled features-list">
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span class="font-weight-bold">Director Information</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Configured to needs</span>
                                        </li>
                                    </ul>
                                    <div class="mt-auto pt-2">
                                        <a href="NICO_LoginPage.aspx" class="btn btn-primary">Get Started</a>
                                    </div>
                                </div>
                            </div>

                            <!-- Card 4 -->
                            <div class="col-12 col-md-6 col-lg-3 pricing-col mb-4" data-aos="fade-up" data-aos-delay="300">
                                <div class="pricing-item price-card">
                                    <h3>Credit Profile Report – Basic</h3>
                                    <div class="price-container">
                                        <div class="price-main">&#8358;5,000</div>
                                    </div>
                                    <ul class="list-unstyled features-list">
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span class="font-weight-bold">Basic Credit Profile</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Overview Summary</span>
                                        </li>
                                    </ul>
                                    <div class="mt-auto pt-2">
                                        <a href="NICO_LoginPage.aspx" class="btn btn-primary">Get Started</a>
                                    </div>
                                </div>
                            </div>

                            <!-- Card 5 -->
                            <div class="col-12 col-md-6 col-lg-3 pricing-col mb-4" data-aos="fade-up" data-aos-delay="400">
                                <div class="pricing-item price-card">
                                    <h3>Credit Profile Report – Detailed</h3>
                                    <div class="price-container">
                                        <div class="price-main">&#8358;10,000</div>
                                    </div>
                                    <ul class="list-unstyled features-list">
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span class="font-weight-bold">Detailed Credit Profile</span>
                                        </li>
                                        <li class="d-flex align-items-start">
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>In-depth Insights</span>
                                        </li>
                                    </ul>
                                    <div class="mt-auto pt-2">
                                        <a href="NICO_LoginPage.aspx" class="btn btn-primary">Get Started</a>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
            <div class="slant" style="background-image: url('NICO_Assets/images/slant.svg');"></div>
        </div>

        <!-- Rest of the page content remains mostly unchanged -->
        <br />
        <br />
        <div class="divider"></div>
        <div class="importantInfo-section">
            <div class="container">
                <div class="row align-items-center justify-content-between" style="margin-top: 1rem;">
                    <div class="col-lg-12" data-aos="fade-up" data-aos-delay="100">
                        <div class="testimonial--wrap">
                            <div class="row importantInfo">
                                <div class="col-md-12 col-lg-12" data-aos="fade-up" data-aos-delay="0">
                                    <div class="col-lg-12" align="center">
                                        <p class="subHeading text-center importantHeader font-weight-bold"
                                            style="font-size: 1.8rem; color: #CC5500;">IMPORTANT INFORMATION</p>
                                        <p class="pb-3 text-justify"
                                            style="max-width: 800px; margin: 0 auto; font-size: 1rem;">You are to cancel
                                            all subscriptions before the next automatic renewal. Our systems are
                                            automated, which means you will be debited upon a new subscription cycle.
                                            However, refunds are not possible once renewed. Monthly reports contain your
                                            Credit Score and Credit Report.
                                        </p>

                                        <p class="legal_Info mb-2" style="font-weight: 600; font-size: 1rem;">1. Get
                                            Easy Access To Your Credit Score!!!</p>
                                        <p class="legal_Info mb-2" style="font-weight: 600; font-size: 1rem;">2. Get
                                            Started, Check Your Credit Score Today</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>


        <!-- Partner/Product Logos Section -->
        <div class="partners-section">
            <div class="container">
                <div class="row justify-content-center align-items-center">
                    <div class="col-md-4 col-sm-6" data-aos="fade-up" data-aos-delay="0">
                        <div class="partner-card">
                            <img src="NICO_Assets/images/plans/nicoscore.jpg" alt="NICO Score" class="partner-logo">
                        </div>
                    </div>
                    <div class="col-md-4 col-sm-6" data-aos="fade-up" data-aos-delay="100">
                        <div class="partner-card">
                            <img src="NICO_Assets/images/plans/xscore.jpg" alt="X-Score" class="partner-logo">
                        </div>
                    </div>
                    <div class="col-md-4 col-sm-6" data-aos="fade-up" data-aos-delay="200">
                        <div class="partner-card">
                            <img src="NICO_Assets/images/plans/consumer_report.jpg" alt="Consumer Report"
                                class="partner-logo">
                        </div>
                    </div>
                    <div class="col-md-4 col-sm-6" data-aos="fade-up" data-aos-delay="300">
                        <div class="partner-card">
                            <img src="NICO_Assets/images/plans/snapcheck.jpg" alt="Snapcheck" class="partner-logo">
                        </div>
                    </div>
                    <div class="col-md-4 col-sm-6" data-aos="fade-up" data-aos-delay="400">
                        <div class="partner-card">
                            <img src="NICO_Assets/images/plans/kyc.jpg" alt="KYC Verification" class="partner-logo">
                        </div>
                    </div>
                </div>
            </div>
        </div>



        <!-- The rest of the page content remains the same -->
        <!-- Start Features 1--->
        <div class="features-lg ">
            <div class="container">
                <div class="row feature align-items-center justify-content-between">
                    <div class="col-lg-7 mb-4 mb-lg-0 section-stack" data-aos="fade-up" data-aos-delay="0">
                        <img src="NICO_Assets/images/credScoree.png" alt="Image" style="max-width:500px;"
                            class="img-fluid">
                    </div>
                    <div class="col-lg-4 section-title" data-aos="fade-up" data-aos-delay="100">
                        <img src="NICO_Assets/images/na-credit-report-vs-credit-score-884x584.png" alt="Image"
                            style="max-width:500px;" class="img-fluid">
                    </div>
                </div>
            </div>
        </div>
        <!-- End Features 1 --->

        <!-- Testimonials and other sections remain unchanged -->
        <!--- Start Testimony --->
        <div class="testimonial-section">
            <div class="container">
                <h1 class="mb-4 font-weight-bold heading text-center">WHAT PEOPLE SAY ABOUT US</h1>
                <div class="row align-items-center justify-content-between">
                    <div class="col-lg-4 mb-5 section-title" data-aos="fade-up" data-aos-delay="0">
                        <h2 class="mb-4 font-weight-bold heading">Testimonials</h2>
                        <p class="mb-4">NICO makes it simple to understand your credit. See how it works and how we can
                            assist you. </p>
                    </div>
                    <div class="col-lg-7" data-aos="fade-up" data-aos-delay="100">
                        <div class="testimonial--wrap">
                            <div class="owl-single owl-carousel no-dots no-nav">
                                <div class="testimonial-item">
                                    <div class="d-flex align-items-center mb-4">
                                        <div class="photo mr-3">
                                            <img src="NICO_Assets/images/person1.jpg" alt="Image" class="img-fluid">
                                        </div>
                                        <div class="author">
                                            <cite class="d-block mb-0">Alaba Olugbenga</cite>
                                        </div>
                                    </div>
                                    <blockquote>
                                        <p>&ldquo;NICO Score was great... Definitely recommend this place.&rdquo;</p>
                                    </blockquote>
                                </div>

                                <div class="testimonial-item">
                                    <div class="d-flex align-items-center mb-4">
                                        <div class="photo mr-3">
                                            <img src="NICO_Assets/images/person2.jpg" alt="Image" class="img-fluid">
                                        </div>
                                        <div class="author">
                                            <cite class="d-block mb-0">Olamide Koledowo</cite>
                                        </div>
                                    </div>
                                    <blockquote>
                                        <p class="text-lowercase">&ldquo;GREAT SERVICE . THANK YOU . HIGHLY
                                            RECOMMENDED.&rdquo;</p>
                                    </blockquote>
                                </div>

                                <div class="testimonial-item">
                                    <div class="d-flex align-items-center mb-4">
                                        <div class="photo mr-3">
                                            <img src="NICO_Assets/images/person3.jpg" alt="Image" class="img-fluid"
                                                style="width: 80px; height: 80px;">
                                        </div>
                                        <div class="author">
                                            <cite class="d-block mb-0">Grace Amole</cite>
                                        </div>
                                    </div>
                                    <blockquote>
                                        <p class="">&ldquo;I am very happy with the results, excellent score in a short
                                            time.&rdquo;</p>
                                    </blockquote>
                                </div>
                            </div>
                            <div class="custom-nav-wrap">
                                <a href="#" class="custom-owl-prev"><span class="icon-keyboard_backspace"></span></a>
                                <a href="#" class="custom-owl-next"><span class="icon-keyboard_backspace"></span></a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!--- End Testimony --->

        <!-- Specialty section remains unchanged -->
        <div class="site-section bg-light">
            <div class="container">
                <div class="row">
                    <div class="feature-1 py-6 md:py-12">
                        <div class="container px-4 mx-auto">
                            <div class="flex -mx-4">
                                <div class="px-4 text-center md:w-10/12 xl:w-8/12 mx-auto">
                                    <h1 class="mb-4 text-4xl font-medium">WE'VE GOT YOU COVERED</h1>
                                </div>
                            </div>

                            <div class="md:flex md:-mx-4 mt-12 md:pt-4">
                                <div class="px-4 md:w-1/3 mt-6 md:mt-0">
                                    <div
                                        class="feature-box text-center p-4 md:p-6 max-w-sm mx-auto border-2 border-solid border-gray-300 rounded md:h-full">
                                        <div class="text-xl p-4 w-16 h-16 mx-auto">
                                            <div class="unit-4-icon mr-4">
                                                <span class="feather-pen-tool"></span>
                                            </div>
                                        </div>
                                        <h5 class="text-xl font-medium mb-4">Your grade will not suffer as a result.
                                        </h5>
                                        <p class="text-black mb-3 text-justify">You can be assured that you will be
                                            getting the appropriate Credit Score from us, this is because we collate the
                                            accurate data from appropriate financial bodies, using our advanced
                                            softwares and automations, your credit score and credit history are updated.
                                            We leave no room for any forms of errors as we know how this can affect the
                                            lives of our customers.
                                        </p>
                                    </div>
                                </div>
                                <div class="px-4 md:w-1/3 mt-6 md:mt-0">
                                    <div
                                        class="feature-box text-center p-4 md:p-6 max-w-sm mx-auto border-2 border-solid border-gray-300 rounded md:h-full">
                                        <div class="text-xl p-4 w-16 h-16 mx-auto">
                                            <div class="unit-4-icon mr-4">
                                                <span class="feather-pen-tool"></span>
                                            </div>
                                        </div>
                                        <h5 class="text-xl font-medium mb-4">Customer Support</h5>
                                        <p class="text-black mb-3 text-justify">Our team of ready to help personals will
                                            guide you through any issues you may have with your Credit Score. Our
                                            primary aim is to make sure you get all the needed information you require
                                            of us to make you grow or maintain your credit score at a range anyone else
                                            would be jealous of.
                                        </p>
                                    </div>
                                </div>
                                <div class="px-4 md:w-1/3 mt-6 md:mt-0">
                                    <div
                                        class="feature-box text-center p-4 md:p-6 max-w-sm mx-auto border-2 border-solid border-gray-300 rounded md:h-full">
                                        <div class="text-xl p-4 w-16 h-16 mx-auto">
                                            <div class="unit-4-icon mr-4">
                                                <span class="feather-pen-tool"></span>
                                            </div>
                                        </div>
                                        <h5 class="text-xl font-medium mb-4">Secured</h5>
                                        <p class="text-black mb-3 text-justify">Our systems are secured and tightly
                                            sealed from third parties. We have deployed the best of security systems on
                                            all our systems to make sure your data is protected from outsiders and
                                            hacker. Your data is well guarded and we intend to keep reinforcing all data
                                            using the latest technologies available today.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Start Banner -->
        <div class="site-section overlay site-cover-2"
            style="background-image: url('NICO_Assets/images/bg3.jpg'); height: 350px;">
            <div class="container">
                <div class="row">
                    <div class="col-lg-7 mx-auto text-center" style="margin-top: 90px;">
                        <h2 class="text-white text-4xl mb-4">Get Easy Access To Your Credit Score!!!</h2>
                        <p class="mb-0"><a href="SignUp_New.aspx" rel="noopener" class="btn btn-primary">Start Now!</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
        <!-- End Banner -->

        <div id="isChecked" data-value=""></div>
    </asp:Content>

    <asp:Content ID="Content4" ContentPlaceHolderID="Scripts" runat="server">
        <script>
            // Initialize AOS animations
            document.addEventListener('DOMContentLoaded', function () {
                AOS.init({
                    duration: 700,
                    easing: 'ease-in-out',
                    once: true
                });

                // Plan toggle functionality
                const planToggle = document.getElementById('planToggle');
                const toggleSlider = document.getElementById('toggleSlider');
                const toggleButtons = document.querySelectorAll('.plan-toggle-btn');
                const personalPlans = document.getElementById('personalPlans');
                const businessPlans = document.getElementById('businessPlans');

                // Set initial active state
                let activePlan = 'personal';

                // Add click event to toggle buttons
                toggleButtons.forEach(button => {
                    button.addEventListener('click', function () {
                        const planType = this.getAttribute('data-plan');

                        // Don't do anything if clicking the already active button
                        if (planType === activePlan) return;

                        // Update active button
                        toggleButtons.forEach(btn => btn.classList.remove('active'));
                        this.classList.add('active');

                        // Move the slider
                        if (planType === 'business') {
                            toggleSlider.style.transform = 'translateX(130px)';
                        } else {
                            toggleSlider.style.transform = 'translateX(0)';
                        }

                        // Smooth transition between plans
                        if (planType === 'business') {
                            personalPlans.classList.remove('visible');
                            personalPlans.classList.add('hidden');

                            // Small delay for smooth transition
                            setTimeout(() => {
                                businessPlans.classList.remove('hidden');
                                businessPlans.classList.add('visible');

                                // Reinitialize AOS for new elements
                                AOS.refresh();
                            }, 300);
                        } else {
                            businessPlans.classList.remove('visible');
                            businessPlans.classList.add('hidden');

                            // Small delay for smooth transition
                            setTimeout(() => {
                                personalPlans.classList.remove('hidden');
                                personalPlans.classList.add('visible');

                                // Reinitialize AOS for new elements
                                AOS.refresh();
                            }, 300);
                        }

                        // Update active plan
                        activePlan = planType;

                        // Update the hidden field if needed
                        document.getElementById('isChecked').setAttribute('data-value', planType);
                    });
                });

                // Equal height logic removed in favor of CSS Flexbox
                // .pricing-item { height: 100% } ensures equal height columns automatically
            });
        </script>
    </asp:Content>