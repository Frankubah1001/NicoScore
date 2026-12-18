<%@ Page Title="About Us | NICO Score" Language="C#" MasterPageFile="~/LandingPageMaster.master" AutoEventWireup="true"
    CodeFile="AboutUs.aspx.cs" Inherits="AboutUs" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
        <link rel="stylesheet" href="NICO_Assets/css/stylessss.css">
        <link rel="stylesheet" href="NICO_Assets/css/style.css">
        <link href="https://www.jqueryscript.net/css/jquerysctipttop.css" rel="stylesheet" type="text/css">
        <style>
            * {
                padding: 0px;
                margin: 0px;
                box-sizing: border-box;
            }

            .card-row {
                display: flex;
                margin-right: -1rem;
                margin-left: -1rem;
                padding: 2rem;
                flex-wrap: wrap;
            }

            h1,
            h2,
            h3,
            h4,
            h5 {
                color: #000839 !important;
                line-height: 1.2;
            }

            .h1,
            h1 {
                font-size: 4.0rem;
            }

            .h5,
            h5 {
                font-size: 20px;
            }

            .card {
                flex: 0 0 31%;
                max-width: 31%;
                padding-right: 1rem;
                padding-left: 1rem;
                position: relative;
                height: auto;
                min-height: 280px;
                margin-bottom: 20px;
            }

            .card-inner {
                box-shadow: 0 1px 6px rgba(61, 65, 84, 0.15);
                min-height: 250px;
                padding: 2rem;
                position: relative;
                overflow: hidden;
                border-radius: .5rem;
                transition: 0.2s ease-in-out;
                cursor: pointer;
                background: #fff;
            }

            .vbg {}

            .card-inner:before {
                width: 0;
                transition: 0.2s;
                z-index: 0;
                content: "";
                background-color: #4c86e7;
                height: 4px;
                position: absolute;
                top: 0;
                left: 0;
            }

            .card:hover .card-inner:before {
                width: 100%;
            }

            .card:hover .card-inner {
                top: -2px;
                box-shadow: 0px 20px 40px 0px rgba(61, 65, 84, 0.15);
            }

            .kk-small {
                font-size: 14px;
                line-height: 1.5;
                color: #555;
            }

            :root {
                --navy: #000839;
                --accent: #CC5500;
                --light-blue: #f4f7ff;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                color: #444;
            }

            /* Hero Section Refinement */
            .header--2 {
                background: linear-gradient(135deg, #ffffff 0%, #f0f4ff 100%);
                padding-top: 30px 0;
                display: flex;
                align-items: center;
            }

            /* Section Headings */
            .section-title {
                text-align: center;
                margin-bottom: 50px;
                position: relative;
            }

            .section-title h2 {
                font-weight: 800;
                font-size: 32px;
                color: var(--navy);
                text-transform: uppercase;
                letter-spacing: 1px;
            }

            .section-title::after {
                content: '';
                width: 60px;
                height: 4px;
                background: var(--accent);
                display: block;
                margin: 15px auto;
            }

            /* Grid Layout for History/About */
            .info-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 30px;
                padding: 40px 0;
            }

            .info-card {
                background: #ffffff;
                padding: 40px;
                border-radius: 15px;
                border: 1px solid #eef0f5;
                transition: all 0.3s ease;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            }

            .info-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
                border-color: #4c86e7;
            }

            .info-card i {
                font-size: 40px;
                color: var(--accent);
                margin-bottom: 20px;
                display: block;
            }

            /* Highlight Box for Independence */
            .independence-banner {
                background: var(--navy);
                color: white;
                padding: 60px;
                border-radius: 20px;
                margin: 50px 0;
                position: relative;
                overflow: hidden;
            }

            .independence-banner h3 {
                color: white !important;
                margin-bottom: 20px;
            }

            .independence-banner p {
                font-size: 18px;
                opacity: 0.9;
                line-height: 1.8;
            }

            /* Video Section styling */
            .video-wrapper {
                border-radius: 20px;
                overflow: hidden;
                box-shadow: 0 20px 50px rgba(0, 0, 0, 0.2);
                height: 100%;
            }

            .video-wrapper img {
                width: 100%;
                height: 100%;
                object-fit: cover;
            }

            .site-nav {
                padding-top: 20px;
                padding-bottom: 20px;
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
                width: 160px;
            }

            .btn-outline-more:hover {
                background-color: navy;
                color: white !important;
                border: none;
            }

            /* Custom Wide Container */
            .container-wide {
                width: 95%;
                /* Reduces the huge side margins */
                max-width: 1400px;
                margin: 0 auto;
                padding: 0 15px;
            }

            .hero-flex-wrapper {
                display: flex;
                align-items: stretch;
                /* This forces both columns to be equal height */
                gap: 30px;
            }

            .hero-text-col {
                display: flex;
                flex-direction: column;
                justify-content: center;
                /* Centers text vertically against the image */
                padding: 40px 0;
            }

            .hero-image-col {
                position: relative;
                min-height: 400px;
                /* Adjust based on how much text you have */
            }

            .hero-image-col img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                /* This makes the image fill the box without stretching */
                border-radius: 15px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            }

            .feature-list {
                list-style: none;
                padding: 0;
                margin: 25px 0;
            }

            .feature-list li {
                margin-bottom: 12px;
                font-size: 16px;
                display: flex;
                align-items: center;
            }

            .feature-list li::before {
                content: '✓';
                color: #CC5500;
                font-weight: bold;
                margin-right: 10px;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="navbarContent" runat="Server">
        <ul class="js-clone-nav d-none d-lg-inline-block text-left site-menu">
            <li><a class="font-weight-bolder text-dark" href="NICO_LandingPage.aspx">Home</a></li>
            <li class="active"><a href="AboutUs.aspx" class="font-weight-bolder text-dark">About Us</a></li>
            <li><a href="Pricing.aspx" class="font-weight-bolder text-dark">Pricing</a></li>
            <li><a href="blogPage.aspx" class="font-weight-bolder text-dark">Blogs</a></li>
        </ul>

        <ul class="js-clone-nav d-none d-lg-inline-block text-left site-menu float-right menu-absolute"
            style="margin-right: 10px;">
            <li class=""><a href="NICO_LoginPage.aspx" class="btn btn-more btn-sm font-weight-bolder text-white"
                    style="width: 160px; border-radius: 20px;">Login</a></li>
            <li class=""><a href="SignUp_New.aspx" class="btn btn-outline-more btn-sm font-weight-bolder"
                    target="_blank">Start Plan</a></li>
        </ul>
    </asp:Content>

    <asp:Content ID="Content3" ContentPlaceHolderID="Body" Runat="Server">

        <div class="header--2" style="background: #fff; padding: 100px 0;">
            <div class="container-wide">
                <div class="hero-flex-wrapper">

                    <div class="col-md-6 hero-text-col">
                        <h1 class="font-weight-bold" style="font-size: 42px; margin-bottom: 20px;">
                            Beyond Credit Scores. <br />
                            <span style="color: #4c86e7;">Empowering Your Future.</span>
                        </h1>

                        <p style="font-size: 18px; color: #555; line-height: 1.6;">
                            NICO is a cutting-edge solution by <strong>FirstCentral Credit Bureau Limited</strong>.
                            We transform raw financial data into strategic insights, giving every Nigerian
                            an equal opportunity to monitor, manage, and master their credit history.
                        </p>

                        <ul class="feature-list">
                            <li><strong>Truly Independent:&nbsp; </strong> No bank ownership ensures 100% unbiased
                                reporting.
                            </li>
                            <li><strong>Global Standard:&nbsp; </strong> Powered by technical partnerships spanning 5
                                countries.</li>
                            <li><strong>Complete Security:&nbsp; </strong> Licensed by the CBN with world-class data
                                encryption.</li>
                            <li><strong>Real-time Access:&nbsp; </strong> Monitor your score anywhere via our secure
                                portals.
                            </li>
                        </ul>

                        <div style="margin-top: 20px;">
                            <a href="SignUp_New.aspx" class="btn btn-primary"
                                style="background: #CC5500; border:none; padding: 15px 40px; border-radius: 30px; font-weight: bold;">
                                Start Your Journey Today
                            </a>
                        </div>
                    </div>

                    <div class="col-md-6 hero-image-col">
                        <img src="NICO_Assets/images/walking.jpeg" alt="NICO Empowerment" />
                    </div>

                </div>
            </div>
        </div>

        <div class="container" style="padding: 80px 0;">
            <div class="section-title">
                <h2>Our Foundation</h2>
            </div>

            <div class="info-grid">
                <div class="info-card">
                    <h4>Incorporation & Licensing</h4>
                    <p>Incorporated as <strong>XDS Solutions Limited</strong> in May 2005 (RC. No 623894). Having
                        satisfied the CBN Act No. 7 of 2007, we were granted our final operating license on May 28,
                        2009.</p>
                </div>

                <div class="info-card">
                    <h4>Global Reach</h4>
                    <p>Part of an emerging global brand committed to turning data into strategic risk management tools.
                        We leverage the technical expertise of <strong>Xpert Decision Systems (XDS) Pty
                            Limited</strong>.</p>
                </div>

                <div class="info-card">
                    <h4>Technical Partnership</h4>
                    <p>Our foundation is built on established operations across South Africa, Ghana, Malawi, United Arab
                        Emirates, and Australia.</p>
                </div>
            </div>
        </div>

        <div class="container">
            <div class="independence-banner">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h3>The Power of Independence</h3>
                        <p>
                            In furtherance of our commitment to credible reporting, FirstCentral maintains a strict
                            policy:
                            <strong>No financial institution is allowed to own equity or participate in
                                management.</strong>
                            This makes us Nigeria’s only truly independent credit bureau.
                        </p>
                    </div>
                    <div class="col-md-4 text-center">
                        <img src="NICO_Assets/images/arrow-blue.svg"
                            style="width: 100px; filter: brightness(0) invert(1);" />
                    </div>
                </div>
            </div>
        </div>

        <div class="container" style="padding: 60px 0;">
            <div class="row">
                <div class="col-md-4">
                    <div style="background: var(--light-blue); padding: 30px; border-radius: 15px; height: 100%;">
                        <h4 style="color: var(--accent) !important;">Our Mission</h4>
                        <p>To professionally manage an independent world-class credit bureau while maintaining a
                            passionate, highly motivated human capital base.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div style="background: var(--light-blue); padding: 30px; border-radius: 15px; height: 100%;">
                        <h4 style="color: var(--accent) !important;">Our Vision</h4>
                        <p>To become the best, preferred, and trusted credit and information reporting agency in
                            Nigeria.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div style="background: var(--light-blue); padding: 30px; border-radius: 15px; height: 100%;">
                        <h4 style="color: var(--accent) !important;">Core Values</h4>
                        <ul style="list-style: none; padding: 0;">
                            <li>✓ Dignity of the Individual</li>
                            <li>✓ Good Corporate Governance</li>
                            <li>✓ Service Excellence</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <div class="container" style="padding-bottom: 80px;">
            <div class="row align-items-center">
                <div class="col-md-7">
                    <div class="video-wrapper" style="height: 400px;">
                        <iframe id="myIframe" width="100%" height="400" src="https://www.youtube.com/embed/_tj-VVlNjZI"
                            style="border:0;" allowfullscreen></iframe>
                    </div>
                </div>
                <div class="col-md-5" style="padding-left: 40px;">
                    <h3 class="font-weight-bold">Watch Our Journey</h3>
                    <p>Our services can be accessed from anywhere across the world through our world-class online
                        portals, apps, and websites.</p>
                </div>
            </div>
        </div>

    </asp:Content>

    <asp:Content ID="Content4" ContentPlaceHolderID="Scripts" Runat="Server">
        <script>
            var iframe = document.getElementById("myIframe");
            if (iframe) {
                iframe.onload = function () {
                    iframe.style.height = iframe.contentWindow.document.body.scrollHeight + 'px';
                }
            }
        </script>
    </asp:Content>