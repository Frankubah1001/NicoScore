<%@ Page Title="" Language="C#" MasterPageFile="~/LandingPageMaster.master" AutoEventWireup="true"
    CodeFile="NICO_LandingPage.aspx.cs" Inherits="NICO_LandingPage" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
        <%-- <link rel="stylesheet" href="NICO_Assets/css/landingPage.css" />--%>
        <style>
            .container,
            .container-lg,
            .container-md,
            .container-sm,
            .container-xl {
                max-width: 1305px;
            }

            .bgimg {
                background: url('NICO_Assets/images/wallpaper2you_287926.jpg');
                padding-top: 70px;
                padding-bottom: 70px;
            }

            .card {
                color: #fff;
                background: url('NICO_Assets/images/bg8.jpg');
            }

            .card a {
                color: #CC5500;
            }

            .tab-panels ul {
                margin: 0;
                padding: 0;
                display: flex;
                width: 100%;
            }

            .tab-panels ul li {
                list-style-type: none;
                flex: 1;
                text-align: center;
                display: inline-block;
                background: #CC5500;
                margin: 2px !important;
                padding: .5em 1.5em;
                border-radius: .5em .5em 0 0;
                color: #fff;
                font-weight: 50;
                cursor: pointer;
            }

            .tab-panels ul li:hover {
                color: #fff;
                background: navy;
            }

            .tab-panels ul li.active {
                color: #fff;
                background: navy;
            }

            .tab-panels .panel {
                display: none;
                background: white;
                color: black;
                padding: 1.5em;
                border-radius: 0 0 .8em .8em;
            }

            .tab-panels .panel.active {
                display: block;
            }

            .container-fluid {
                width: 75%;
                margin-top: 50px;
                margin-bottom: 50px;
                padding-top: 50px;
                padding-bottom: 50px;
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

            .fit {
                max-width: 100%;
                max-height: 95%;
                width: 380px;
                height: 300px;
                border: 1px solid;
                margin-left: 20px;
            }

            .service {
                color: #CC5500;
            }

            .unit-4 .unit-4-icon span {
                color: #CC5500;
            }

            html {
                scroll-behavior: smooth;
            }

            input:focus~label,
            textarea:focus~label,
            input:valid~label,
            textarea:valid~label {
                font-size: 0.75em;
                color: #999;
                top: -5px;
                -webkit-transition: all 0.225s ease;
                transition: all 0.225s ease;
            }

            .styled-input {
                float: left;
                width: 300px;
                margin: 1rem -7px;
                position: relative;
                border-radius: 4px;
            }

            .styled-input label {
                color: #999;
                padding: 1.3rem 30px 1rem 30px;
                position: absolute;
                top: 10px;
                left: 0;
                -webkit-transition: all 0.25s ease;
                transition: all 0.25s ease;
                pointer-events: none;
            }

            .styled-input.wide {
                width: 650px;
                max-width: 100%;
            }

            ::placeholder {
                color: #000839;
                opacity: 1;
                /* Firefox */
                font-size: 14px;
            }

            :-ms-input-placeholder {
                /* Internet Explorer 10-11 */
                color: #000839;
            }

            :-ms-input-placeholder {
                /* Microsoft Edge */
                color: #000839;
            }

            input,
            textarea {
                padding: 5px;
                border: 0;
                width: 100%;
                font-size: 1rem;
                background-color: #ffffff;
                color: navy;
                border-radius: 4px;
                padding-left: 20px;
            }

            input:focus,
            textarea:focus {
                outline: 0;
            }

            input:focus~span,
            textarea:focus~span {
                width: 100%;
                -webkit-transition: all 0.075s ease;
                transition: all 0.075s ease;
            }

            textarea {
                width: 100%;
                min-height: 15em;
            }

            .input-container {
                width: 650px;
                max-width: 100%;
                margin: 20px auto 25px auto;
            }

            .submit-btn {
                float: right;
                padding: 7px 35px;
                border-radius: 60px;
                display: inline-block;
                background-color: #4b8cfb;
                color: white;
                font-size: 18px;
                cursor: pointer;
                box-shadow: 0 2px 5px 0 rgba(0, 0, 0, 0.06), 0 2px 10px 0 rgba(0, 0, 0, 0.07);
                -webkit-transition: all 300ms ease;
                transition: all 300ms ease;
            }

            .submit-btn:hover {
                transform: translateY(1px);
                box-shadow: 0 1px 1px 0 rgba(0, 0, 0, 0.10), 0 1px 1px 0 rgba(0, 0, 0, 0.09);
            }

            input[type=checkbox]+label {
                color: #ccc;
                font-style: italic;
            }

            input[type=checkbox]:checked+label {
                color: #f00;
                font-style: normal;
            }

            @media only screen and (min-width: 1000px) and (max-width: 1800px) {
                .fit {
                    max-width: 100%;
                    max-height: 95%;
                    margin-left: 106px !important;
                }

                .bv {
                    width: 735px;
                    height: 800px;
                }

                .intro {
                    padding: 65px 122px 60px 0px;
                }

                .klm {
                    padding-top: 50px;

                }

                .mkl {
                    width: 550px;
                    height: 380px;
                    margin-top: 6%;
                    margin-bottom: 6%;
                }
            }

            @media only screen and (min-width: 1680px) and (max-width: 2500px) {
                .fit {
                    max-width: 75%;
                    max-height: 95%;
                    margin-left: -110px;
                }

                .container-fluid {
                    margin-right: 0px;
                }

                .bv {
                    width: 935px;
                    height: 900px;
                }

                .intro {
                    padding: 65px 122px 60px 0px;
                }

                .klm {
                    padding-top: 50px;

                }

                .mkl {
                    width: 940px;
                    height: 380px;
                    margin-top: 5%;
                    margin-bottom: 6%;
                }
            }

            @media only screen and (min-width: 360px) and (max-width: 1400px) {
                .fit {
                    margin-left: -25px;
                }

                .col-lg-5 .bv {
                    width: 560px;
                    height: 600px;
                }

                .intro {
                    padding: 110px 40px 60px 20px;
                }

                .submit-btn {
                    width: 100%;
                    float: none;
                    text-align: center;
                }

                .styled-input {
                    width: 100%;
                }

                .mkl {
                    width: 400px;
                    height: 220px;
                    margin-top: 3%;
                    margin-bottom: 1%;
                }

                .nbh {
                    margin-top: 3%;
                }

                .bghh {
                    width: 400px;
                    margin-top: 0%
                }

                .klm {
                    font-size: 25px;
                    padding-top: 50px;

                }
            }

            @media only screen and (min-width: 985px) and (max-width: 1060px) {
                .hby {
                    display: none;
                }

                .bgk {
                    max-width: 100%;
                    flex: none;
                }

                .sew {
                    width: 70% !important;
                }

                .klm {
                    padding-top: 50px;

                }
            }

            @media only screen and (min-width: 0px) and (max-width: 998px) {
                .hby {
                    display: none;
                }

                .bgk {
                    max-width: 100%;
                    flex: none;
                }

                .bew {
                    display: none;
                }

                .sew {
                    width: 80% !important;
                }

                .kll {
                    display: none;
                }

                .intro {
                    max-width: 100%;
                    flex: none;
                    padding: 110px 40px 60px 40px;
                }

                .deg {
                    width: 100%;
                    padding-left: 150px;
                }

                .klm {
                    padding-top: 50px;

                }

                .gtb {
                    width: 170px;
                    text-align: center;
                }
            }

            @media only screen and (min-width: 991px) and (max-width: 1348px) {
                .gtb {
                    width: 170px;
                    text-align: center;
                }

                .new {
                    max-width: 100%;
                    flex: none;
                }

                .klm {
                    padding-top: 50px;

                }

                .bew {
                    display: none;
                }

                .sew {
                    width: 80% !important;
                }
            }

            .hby {
                width: 700px;
                height: 350px;
                margin-top: 5%;
            }

            #myIframe {
                width: 700px !important;
                height: 350px !important;
            }

            .sew {
                width: 80%;
            }
        </style>
    </asp:Content>
    <asp:Content ID="Content2" ContentPlaceHolderID="navbarContent" runat="Server">
        <ul class="js-clone-nav d-none d-lg-inline-block text-left site-menu">
            <li class="active"><a class="font-weight-bolder text-dark" href="#home">Home</a></li>
            <li><a href="AboutUs.aspx" class="font-weight-bolder text-dark">About Us</a></li>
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
    <asp:Content ID="Content3" ContentPlaceHolderID="Body" runat="Server">
        <!-- Start Hero Image-->
        <div class="" id="home" style="background-color: #f8f8f8;">
            <div class="container">
                <div class="row align-items-center justify-content-between">
                    <div class="col-lg-7 intro">
                        <h1 class="mb-3 mt-5" data-aos="fade-up" data-aos-delay="0"
                            style="font-family: Sharp Sans,sans-serif; font-weight: 600">
                            FirstCentral Credit Bureau is Nigeria’s First and Truly Independent Credit Intelligence
                            Firm.</h1>
                        <h2 class="mb-3" data-aos="fade-up" data-aos-delay="0">Know Your Credit. Shape Your Future.</h2>
                        <p class="mb-3" data-aos="fade-up" data-aos-delay="0" style="padding-right: 50px;">
                        <h5> The NICOCred Score platform helps Nigerians understand, protect, and improve their
                            credit standing- so they can access better financial opportunities with confidence.</h5>
                        </p>
                        <div class="mb-3">
                            <h4 class="mb-2" data-aos="fade-up" data-aos-delay="100">How NicoCred Score Works</h4>
                            <ul class="mb-0" data-aos="fade-up" data-aos-delay="100"
                                style="list-style: none; padding-left: 0;">
                                <li>
                                    <h5>1. Sign Up</h5>
                                </li>
                                <li>
                                    <h5>2. Verify Your Identity</h5>
                                </li>
                                <li>
                                    <h5>3. View Your Score</h5>
                                </li>
                                <li>
                                    <h5>4. Understand Your Report</h5>
                                </li>
                                <li>
                                    <h5>5. Take Action</h5>
                                </li>
                            </ul>
                        </div>
                        <br />
                        <p><a href="Get_Started.aspx" rel="noopener" class="btn btn-more">Get Started!</a></p>
                    </div>
                    <div class="col-lg-5 kll">
                        <img class="bv" src="NICO_Assets/images/photo-1600521842481-154e658d3ebf.jpg" />
                    </div>
                </div>
            </div>

        </div>
        <!-- End Hero Image-->

        <!-- Start Section 1 -->
        <div class="site-section">
            <div class="container">
                <div class="row">
                    <div class="col-lg-8 text-center hby" style="">
                        <iframe id="myIframe" src="https://www.youtube.com/embed/bB1vgimZw2Y"
                            title="YouTube video player" frameborder="0"
                            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                            allowfullscreen="true"></iframe>
                    </div>
                    <div class="col-lg-4 text-left bgk" style="margin-top: 5%">
                        <h2 class="font-weight-bold mb-4">FirstCentral Live Session</h2>
                        <p class="mb-0">
                        <h5>To get everyone well informed about their Credit Score and Credit History, FirstCentral has
                            consistently hosted live sessions to enlighten the public. This will give all our customers
                            the edge
                            they need among their contemporaries to stay ahead with an enviable credit score.
                        </h5>
                        </p>
                        <br />

                    </div>
                </div>
            </div>
        </div>

        <!-- End Section 1 -->

        <!-- Start Accolades -->
        <div class="field__item bgimg">
            <section
                class="paragraph paragraph--type--single-column-section paragraph--view-mode--default ned--bg-dark section-vertical-padding">
                <div class="container">
                    <div class="field__item">
                        <section class="platform platform--4">
                            <div class="row">
                                <div class="col-xl-7">
                                    <div
                                        class="field field--name-field-title field--type-string field--label-hidden field__item">
                                        <h2 style="color: white;"><b>Accolades</b></h2>
                                    </div>
                                    <p>
                                    <h5 class="text-white text-description">Who we are, and what we stand for have been
                                        recognized by people across different niches of
                                        life, hence we stand out among the rest. Giving our customers a world class
                                        level of support,
                                        even as they begin their journey to an enviable credit score.
                                    </h5>
                                    </p>
                                </div>
                            </div>
                            <div class="row">
                                <div onclick="window.open('NigerianBanks.aspx','mywindow');" style="cursor: pointer;"
                                    class="col-lg-4 mb-5">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2 class="card-title"><a href="#">Leader</a></h2>
                                            <p class="card-text">Go-to option for <a href="NigerianBanks.aspx"
                                                    class="font-weight-bold" style="color: lemonchiffon;">Nigerian
                                                    Banks</a>, 2021.</p>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-lg-4 mb-5">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2 class="card-title"><a href="#">1st</a></h2>

                                            <p class="card-text">Independent licenced credit bureau in Nigeria. </p>

                                        </div>
                                    </div>

                                </div>
                                <div class="col-lg-4 mb-5">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2 class="card-title"><a href="#">All</a></h2>

                                            <p class="card-text">Loan Seekers use NICOCred Score.</p>

                                        </div>
                                    </div>

                                </div>
                                <div class="col-lg-4 mb-5">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2 class="card-title"><a href="#">#1</a></h2>

                                            <p class="card-text">Fraud Protection Policy & independent analyst.</p>

                                        </div>
                                    </div>

                                </div>
                                <div class="col-lg-4 mb-5">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2 class="card-title"><a href="#">90%</a></h2>

                                            <p class="card-text">Most Financial Institutions use NICOCred Score.</p>

                                        </div>
                                    </div>

                                </div>
                                <div class="col-lg-4 mb-5">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2 class="card-title"><a href="#">Leader</a></h2>
                                            <p class="card-text">Best Credit Data for lending Decisions, 2021.</p>
                                        </div>
                                    </div>

                                </div>
                            </div>

                        </section>

                    </div>

                </div>
            </section>
        </div>
        <!-- End Accolades -->

        <!-- Start Our Solutions -->
        <div class="container-fluid deg" id="solution">
            <div class="row">
                <div class="col-12">
                    <div class="row">
                        <div class="col-lg-4">
                            <div>
                                <h2 class="font-weight-bolder">Explore our solutions</h2>
                            </div>
                        </div>
                        <div class="col-lg-8 float-left">
                            <div class="text-black">
                                <h5 class="mb-3">
                                    Your credit score is more than a number - it’s your financial reputation.
                                </h5>
                                <ul style="list-style-type: circle; padding-left: 1rem;">
                                    <li>
                                        <h5>Decision management</h5>
                                    </li>
                                    <li>
                                        <h5>Development of customers</h5>
                                    </li>
                                    <li>
                                        <h5>Solutions for scoring</h5>
                                    </li>
                                    <li>
                                        <h5>Protection against fraud</h5>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="tab-panels col-12">

                    <br />
                    <br />
                    <!-- creating tabs here -->
                    <ul class="tabs">
                        <li rel="panel-1" class="active gtb" style="margin-bottom: 10px;">
                            <h5 class="text-white"><b style="font-size: 14px;">DECISION MANAGEMENT</b></h5>
                        </li>
                        <li rel="panel-2" class="gtb" style="margin-bottom: 10px;">
                            <h5 class="text-white"><b style="font-size: 14px;">DEVELOPMENT OF CUSTOMERS</b></h5>
                        </li>
                        <li rel="panel-3" class="gtb" style="margin-bottom: 10px;">
                            <h5 class="text-white"><b style="font-size: 14px;">SOLUTIONS FOR SCORING</b></h5>
                        </li>
                        <li rel="panel-4" class="gtb" style="margin-bottom: 10px;">
                            <h5 class="text-white"><b style="font-size: 14px;">PROTECTION AGAINST FRAUD</b></h5>
                        </li>
                    </ul>
                    <div id="panel-1" class="panel active">
                        <div class="row">
                            <div class="col-lg-6 new">
                                <h4> What distinguishes NICO.</h4>
                                <p class="sew">
                                    NICOCred Score is powered by <strong>verified credit data</strong> reported by
                                    regulated financial
                                    institutions and maintained by <strong>FirstCentral Credit Bureau</strong>, one of
                                    Nigeria’s leading
                                    credit bureaus.
                                <p>Your score is:</p>
                                <p>• Based on objective data</p>
                                <p>• Updated as new information is reported</p>
                                <p>• Designed to support fair and responsible credit decisions</p>



                                </p>
                            </div>
                            <div class="col-lg-6 bew">
                                <img class="fit" src="NICO_Assets/images/acc2.jpg" />
                            </div>
                        </div>
                    </div>
                    <div id="panel-2" class="panel">
                        <div class="row">
                            <div class="col-lg-6 new">
                                <h4>This is your ideal portfolio.</h4>
                                <p class="sew">
                                    NICOCred Score assists your business in designing and executing an intelligent,
                                    integrated
                                    strategy for attracting,
                                    delighting, and maintaining your ideal portfolio of clients by connecting every
                                    action you make - marketing offers, risk analyses, onboarding messages,
                                    pricing modifications. With NICOCred Score, your company can compete and win in an
                                    increasingly competitive market.

                                </p>

                            </div>
                            <div class="col-lg-6 bew">
                                <img class="fit" src="NICO_Assets/images/acccc.jpg" />
                            </div>
                        </div>
                    </div>
                    <div id="panel-3" class="panel">
                        <div class="row">
                            <div class="col-lg-6 new">
                                <h4>Concise, easily-understood risk measurement.</h4>
                                <p class="sew">
                                    Built on predictive analytics created from huge data stores of consumer behavior,
                                    NICOCred Score® Scoring Solutions distill data down to a score, as a concise
                                    measurement of
                                    risk.
                                    NICOCred Score Scoring Solutions are easily understood and provide automated
                                    decision-making
                                    capability that can be
                                    integrated into a company’s operations as the basis for taking action.


                                </p>
                            </div>
                            <div class="col-lg-6 bew">
                                <img class="fit" src="NICO_Assets/images/acco.jpg" />
                            </div>
                        </div>
                    </div>

                    <div id="panel-4" class="panel">
                        <div class="row">
                            <div class="col-lg-6 new">
                                <h4>NICOCred Score improves both security and convenience.</h4>
                                <p class="sew">
                                    NICOCred Score assists your firm in striking the proper balance between risk
                                    management and
                                    customer
                                    experience by taking a holistic approach to preventing and detecting fraud and money
                                    laundering
                                    across the enterprise. We are dedicated to continual and expert-led innovation in
                                    technology and
                                    sophisticated analytics. NICOCred Score assists you in driving profitable
                                    development while
                                    safeguarding your
                                    bottom line and being compliant.

                                </p>

                            </div>
                            <div class="col-lg-6 bew">
                                <img class="fit" src="NICO_Assets/images/accolade.jpg" />
                            </div>
                        </div>

                    </div>
                </div>
                <!-- row ends here -->

            </div>
            <!--container end here -->
        </div>
        <!-- End Our Solutions -->

        <!-- Start Why NICO -->
        <div class="site-section overlay site-cover-2"
            style=" height: 400px; background-image: url('NICO_Assets/images/bg3.jpg')">
            <div class="container">
                <div class="row">
                    <div class="col-lg-8 mx-auto text-center" style="margin-top: 3%">
                        <h2 class="text-white mb-4 font-weight-bold">Why Use NICOCred Score</h2>
                        <p>
                        <h5 class="mb-0 text-white text-justify">With our user-friendly platform, easy to interpret
                            reports, innovate, and value-adding services at affordable prices, we leverage tested and
                            world-class technological processes to deliver value to all our customers. Giving you the
                            right support in every step of the way, as you work to a credit score worthy of emulation.
                        </h5>
                        </p>
                        <br />
                        <p><a href="Get_Started.aspx" rel="noopener" class="btn btn-more">Get Started!</a></p>
                    </div>
                </div>
            </div>
        </div>
        <br />


        <!-- End Why NICO -->
        <div class="row header-container" style="margin-left: 105px; margin-top: 4rem;">
            <div class="col-lg-12">
                <div class="col-lg-12 title-col">
                    <div>
                        <h2 class="font-weight-bolder float-left">Leading Companies Trust NICOCred Score
                        </h2>
                    </div>
                </div>
            </div>
        </div>

        <div class="row mb-5" style="margin-left: 120px; margin-top: 2rem;">
            <div class="col-md-6 col-lg-3 mb-5">
                <div class="number number--9">
                    <div class="number-body">
                        <h2 class="number-digit font-weight-bold">2/3</h2>
                        <p class="test number-data font-weight-bold">Of the largest banks in Nigeria</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3 mb-5">
                <div class="number number--9">
                    <div class="number-body">
                        <h2 class="number-digit font-weight-bold">95%</h2>
                        <p class="test number-data font-weight-bold">Of the largest banks in Nigeria</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3 mb-5">
                <div class="number number--9">
                    <div class="number-body">
                        <h2 class="number-digit font-weight-bold">600+</h2>
                        <p class="test number-data font-weight-bold">Loan Companies</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3 mb-5">
                <div class="number number--9">
                    <div class="number-body">
                        <h2 class="number-digit font-weight-bold">150+</h2>
                        <p class="test number-data font-weight-bold">Corporate Organisations</p>

                    </div>
                </div>
            </div>
        </div>

        <!-- Start Brands -->
        <div class="py-3" id="partners" style="padding-top: 4rem !important; padding-bottom: 4rem !important;">
            <div class="card-header text-center">
                <h1 class="font-weight-bolder" style="color: #000839;">Our Partners</h1>
            </div>
            <div class="container">

                <div class="owl-logos owl-carousel">
                    <div class="item">
                        <img src="NICO_Assets/images/1-logo.png" alt="Image" class="img-fluid">
                    </div>
                    <div class="item">
                        <img src="NICO_Assets/images/2-logo.png" alt="Image" class="img-fluid">
                    </div>
                    <div class="item">
                        <img src="NICO_Assets/images/3-Logo.png" alt="Image" class="img-fluid">
                    </div>
                    <div class="item">
                        <img src="NICO_Assets/images/4-logo.png" alt="Image" class="img-fluid">
                    </div>
                    <div class="item">
                        <img src="NICO_Assets/images/5-logo.png" alt="Image" class="img-fluid">
                    </div>
                    <div class="item">
                        <img src="NICO_Assets/images/6-logo.png" alt="Image" class="img-fluid">
                    </div>


                </div>


            </div>


        </div>
        <div style="margin: 0 auto;">
            <div align="center">
                <a href="NigerianBanks.aspx" rel="noopener" class="btn btn-more">All Stories!</a>
            </div>

        </div>
        <hr />
        <br />
        <br />
        <div class="container">

            <div class="field__item">

                <div class="paragraph">
                    <div class="cta cta--6">
                        <div class="row">
                            <div class="col-lg">
                                <div class="">
                                    <h2 class="font-weight-bolder">Check out the NICOCred Score Decisions Blog</h2>
                                </div>
                            </div>
                            <div class="col-lg">
                                <div class="cta-content-col">
                                    <div class="cta-content">
                                        <div class="">
                                            <h3 class="font-weight-bold">Follow us</h3>
                                        </div>
                                        <p class="">
                                        <h5>Stay up to date with the most credible information about Credit Scoring and
                                            Credit History, by
                                            visiting our blog section today. A lot changes on a daily basis, and we make
                                            sure we keep watch
                                            of those changes, and then bring them to your notice, all of these will be
                                            on all our media
                                            platforms.
                                        </h5>
                                        </p>
                                        <div class=""><a href="blogPage.aspx" class="btn btn-more">Stay Updated</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>

        </div>
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <!-- End Brands -->
        <!-- Testimonials Start -->


        <!-- Testimonials Ends -->
        <!-- Start Banner -->
        <div class="site-section overlay site-cover-2" align="center"
            style="padding-top: 2rem; padding-right: 0px; padding-bottom:2rem; padding-left: 0px;  background-image: url('NICO_Assets/images/img_v_2-min.jpg') ">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12 mx-auto">
                        <div class="card mkl">
                            <div class="card-header text-center nbh">
                                <h2 class="text-white font-weight-bolder klm">Our Support Is Always Ready To Assist</h2>
                            </div>
                            <div class="card-body bghh">
                                <p>
                                <h5 class="mb-0 text-white text-center">Get in touch today, if anything feels unclear to
                                    you. Our skilled support team is always ready and
                                    welcoming to assist you. We make sure that everyone who reaches out to us for
                                    support or
                                    clarity leavies satisfied and also a better enlightened person.</h5>
                                </p>
                                <br />
                                <p><a href="ContactPage.aspx" class="btn btn-more" style="color:white;">Contact Us</a>
                                </p>
                            </div>

                        </div>

                    </div>

                    <%-- <div class="col-lg-6 mx-auto float-right">

                        <div class="row input-container">
                            <div class="col-xs-12">
                                <div class="styled-input wide">
                                    <input type="text" required placeholder="Name" />
                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12" style="padding-left: 0px; padding-right: 0px;">
                                <div class="styled-input">
                                    <input type="text" required placeholder="Email" />

                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12" style="padding-left: 0px; padding-right: 0px;">
                                <div class="styled-input" style="float:right;">
                                    <input type="text" required placeholder="Phone Number" />
                                </div>
                            </div>
                            <div class="col-xs-12">
                                <div class="styled-input wide">
                                    <textarea required placeholder="Message"></textarea>
                                </div>
                            </div>
                            <div class="col-xs-12">
                                <div class="btn btn-more">Send Message</div>
                            </div>
                        </div>
                </div>--%>

            </div>
        </div>
        </div>

        <!-- End Banner -->
    </asp:Content>

    <asp:Content ID="Content4" ContentPlaceHolderID="Scripts" runat="Server">
        <script>

            // Note to self: make it smarter
            $(document).ready(function () {

                // Step -1 : Create an event for click to each panel
                $('.tab-panels .tabs li').on('click', function () { //$-1 starts
                    $('.tab-panels .tabs .active').removeClass('active'); // removes active class from li that was clicked
                    $(this).addClass('active'); // adding the active class to this so switching tabs would switch the active class to the current li that was clicked and remove active class from previous li
                    var paneltoshow = $(this).attr('rel'); // storing and later on referencing li that was clicked using rel attribute. You can use anything else with say, data-yourIdname instead of rel. Upto you.
                    //alert(paneltoshow); 			              	
                    $('.tab-panels .panel.active').slideUp('100', function () {
                        $(this).removeClass('active');  						//console.log(this);

                        $('#' + paneltoshow).delay('100').slideDown(function () {
                            $(this).addClass('active');	 					//console.log(this);		
                        });
                    });

                }); //$-1 ends
            });
            /* ready ends here */

        </script>
        <script>
            // Selecting the iframe element
            var iframe = document.getElementById("myIframe");

            // Adjusting the iframe height onload event
            iframe.onload = function () {
                iframe.style.height = iframe.contentWindow.document.body.scrollHeight + 'px';
            }
        </script>
    </asp:Content>