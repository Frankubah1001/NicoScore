<%@ Page Title="" Language="C#" MasterPageFile="~/LandingPageMaster.master" AutoEventWireup="true"
    CodeFile="ContactPage.aspx.cs" Inherits="ContactPage" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@3.3.7/dist/css/bootstrap.min.css" />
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
            }

            .tab-panels ul li {
                list-style-type: none;
                display: inline-block;
                background: #CC5500;
                margin: 0;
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
                margin-left: 106px;
            }

            .form-box {
                width: 50%;
                margin: auto;
                padding-top: 20px;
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

            @media only screen and (min-width: 1000px) and (max-width: 1800px) {
                .fit {
                    max-width: 100%;
                    max-height: 95%;
                    margin-left: 106px !important;
                }
            }

            @media only screen and (min-width: 1680px) and (max-width: 2500px) {
                .fit {
                    max-width: 75%;
                    max-height: 95%;
                    margin-left: -100px;
                }

                .container-fluid {
                    margin-right: 0px;
                }
            }

            @media only screen and (min-width: 360px) and (max-width: 1000px) {
                .fit {
                    margin-left: -25px;
                }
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

            @media only screen and (max-width: 768px) {
                .styled-input {
                    width: 100%;
                }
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

            ::-ms-input-placeholder {
                /* Microsoft Edge */
                color: #000839;
            }

            input,
            textarea {
                padding: 5px;
                border: 0;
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
                box-shadow: 0 2px 5px 0 rgba(0, 0, 0, 0.06),
                    0 2px 10px 0 rgba(0, 0, 0, 0.07);
                -webkit-transition: all 300ms ease;
                transition: all 300ms ease;
            }

            .submit-btn:hover {
                transform: translateY(1px);
                box-shadow: 0 1px 1px 0 rgba(0, 0, 0, 0.10),
                    0 1px 1px 0 rgba(0, 0, 0, 0.09);
            }

            @media (max-width: 768px) {
                .submit-btn {
                    width: 100%;
                    float: none;
                    text-align: center;
                }
            }

            input[type=checkbox]+label {
                color: #ccc;
                font-style: italic;
            }

            input[type=checkbox]:checked+label {
                color: #f00;
                font-style: normal;
            }
        </style>
    </asp:Content>
    <asp:Content ID="Content2" ContentPlaceHolderID="navbarContent" Runat="Server">
        <ul class="js-clone-nav d-none d-lg-inline-block text-left site-menu">
            <li class="active"><a class="font-weight-bolder text-dark" href="NICO_LandingPage.aspx">Home</a></li>
            <li><a href="Pricing.aspx" class="font-weight-bolder text-dark">Pricing</a></li>
            <li><a href="blogPage.aspx" class="font-weight-bolder text-dark">Blog</a></li>
            <li><a href="ContactPage.aspx" class="font-weight-bolder text-dark">Contact Us</a></li>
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

        <main role="main">
            <div class="site-section overlay site-cover-2"
                style=" height: 400px; background-image: url('NICO_Assets/images/PricingPage/coins.jpg')">
                <div class="container" style="margin-top: 100px; max-width: 1543px; width: 1350px;">
                    <div class="row">
                        <div class="col-lg-6">
                            <header class="section-full-width ned--bg-light alt UTF-8"
                                data-bg-class="ned--bg-light alt">
                                <div class="header header--2">
                                    <div class="container">
                                        <div class="row no-gutters">
                                            <div class="header-content-col">
                                                <div class="header-content" style="margin-top: 60px;">
                                                    <h1 class="text-white">Contact Us</h1>
                                                    <h2 class="text-white">We want to hear from you.</h2>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                </div>

                            </header>

                        </div>

                        <div class="col-lg-6">
                            <div class="header-form ned--bg-light">
                                <div
                                    class="field field--name-field-webform field--type-webform field--label-hidden field__item">
                                    <div class="form-box"
                                        style="border: 1px solid lightgray; padding: 25px; width: 90%;">
                                        <h3 class="text-white">Get In Touch</h3>
                                        <form role="form" id="contact-form">
                                            <!-- firstname field -->
                                            <div class="form-group">
                                                <label for="form-firstname-field" class="sr-only">Firstname</label>
                                                <div class="input-group">
                                                    <div class="input-group-addon"><span
                                                            class="glyphicon glyphicon-user"></span></div>
                                                    <input type="text" class="form-control" id="form-name-field"
                                                        value="" placeholder="Firstname">
                                                </div>
                                            </div>
                                            <!-- lastname field -->
                                            <div class="form-group">
                                                <label for="form-lastname-field" class="sr-only">Lastname</label>
                                                <div class="input-group">
                                                    <div class="input-group-addon"><span
                                                            class="glyphicon glyphicon-user"></span></div>
                                                    <input type="text" class="form-control" id="form-lastname-field"
                                                        value="" placeholder="Lastname">
                                                </div>
                                            </div>
                                            <!-- email field -->
                                            <div class="form-group">
                                                <label for="form-email-field" class="sr-only">Email</label>
                                                <div class="input-group">
                                                    <div class="input-group-addon"><span
                                                            class="glyphicon glyphicon-envelope"></span></div>
                                                    <input type="email" class="form-control" id="form-email-field"
                                                        value="" placeholder="Email">
                                                </div>
                                            </div>
                                            <!-- phone field -->
                                            <div class="form-group">
                                                <label for="form-phone-field" class="sr-only">Phone</label>
                                                <div class="input-group">
                                                    <div class="input-group-addon"><span
                                                            class="glyphicon glyphicon-phone"></span></div>
                                                    <input type="tel" class="form-control" id="form-phone-field"
                                                        value="" placeholder="Phone">
                                                </div>
                                            </div>
                                            <!-- job Title field -->
                                            <div class="form-group">
                                                <label for="form-job-title-field" class="sr-only">Job Title</label>
                                                <div class="input-group">
                                                    <div class="input-group-addon"><span
                                                            class="glyphicon glyphicon-folder-close"></span></div>
                                                    <input type="text" class="form-control" id="form-job-title-field"
                                                        value="" placeholder="Job Title">
                                                </div>
                                            </div>
                                            <!-- company field -->
                                            <div class="form-group">
                                                <label for="form-company-field" class="sr-only">Company</label>
                                                <div class="input-group">
                                                    <div class="input-group-addon"><span
                                                            class="glyphicon glyphicon-home"></span></div>
                                                    <input type="text" class="form-control" id="form-company-field"
                                                        value="" placeholder="Company">
                                                </div>
                                            </div>
                                            <!-- industry field -->
                                            <div
                                                class="inline-material-icon-domain js-form-item form-item js-form-type-select form-type-select js-form-item-industry form-item-industry form-no-label mb-4">
                                                <div class="input-group">
                                                    <div class="input-group-addon">
                                                        <span class=" glyphicon glyphicon-briefcase"></span>
                                                    </div>
                                                    <select class="inline-expand-icon form-select required form-control"
                                                        data-drupal-selector="edit-industry"
                                                        data-msg-required="Industry field is required."
                                                        id="edit-industry" name="industry" required="required"
                                                        aria-required="true">
                                                        <option value="">Industry</option>
                                                        <option value="Automotive">Automotive</option>
                                                        <option value="Banking">Banking</option>
                                                        <option value="Alternative Lending">Alternative Lending</option>
                                                        <option value="Leasing &amp; Rental">Leasing &amp; Rental
                                                        </option>
                                                        <option value="Credit Bureau">Credit Bureau</option>
                                                        <option value="Capital Markets">Capital Markets</option>
                                                        <option value="Collection Agency">Collection Agency</option>
                                                        <option value="Government">Government</option>
                                                        <option value="Healthcare">Healthcare</option>
                                                        <option value="Insurance">Insurance</option>
                                                        <option value="Retail">Retail</option>
                                                        <option value="Education">Education</option>
                                                        <option value="Pharma">Pharma</option>
                                                        <option value="Energy and Utilities">Energy and Utilities
                                                        </option>
                                                        <option value="Manufacturing">Manufacturing</option>
                                                        <option value="Hi-Tech Manufacturing">Hi-Tech Manufacturing
                                                        </option>
                                                        <option value="Professional Services">Professional Services
                                                        </option>
                                                        <option value="Software">Software</option>
                                                        <option value="Telecommunications">Telecommunications</option>
                                                        <option value="Transportation &amp; Logistics">Transportation
                                                            &amp; Logistics</option>
                                                        <option value="Media &amp; Entertainment">Media &amp;
                                                            Entertainment</option>
                                                        <option value="Travel &amp; Hospitality">Travel &amp;
                                                            Hospitality</option>
                                                        <option value="Other">Other</option>
                                                    </select>
                                                </div>
                                            </div>

                                            <!-- country field -->
                                            <div
                                                class="inline-material-icon-public form-item form-type-select form-item-country form-no-label mb-4">
                                                <div class="input-group">
                                                    <div class="input-group-addon">
                                                        <span class="glyphicon glyphicon-globe"></span>
                                                    </div>
                                                    <select class="inline-expand-icon form-select required form-control"
                                                        data-drupal-selector="edit-country" id="edit-country"
                                                        name="country" required="required" aria-required="true">
                                                        <option value="">Country</option>
                                                        <option value="United States">United States</option>
                                                        <option value="Afghanistan">Afghanistan</option>
                                                        <option value="Aland Islands">Aland Islands</option>
                                                        <option value="Albania">Albania</option>
                                                        <option value="Algeria">Algeria</option>
                                                        <option value="American Samoa">American Samoa</option>
                                                        <option value="Andorra">Andorra</option>
                                                        <option value="Angola">Angola</option>
                                                        <option value="Anguilla">Anguilla</option>
                                                        <option value="Antarctica">Antarctica</option>
                                                        <option value="Antigua and Barbuda">Antigua and Barbuda</option>
                                                        <option value="Argentina">Argentina</option>
                                                        <option value="Armenia">Armenia</option>
                                                        <option value="Aruba">Aruba</option>
                                                        <option value="Australia">Australia</option>
                                                        <option value="Austria">Austria</option>
                                                        <option value="Azerbaijan">Azerbaijan</option>
                                                        <option value="Bahamas">Bahamas</option>
                                                        <option value="Bahrain">Bahrain</option>
                                                        <option value="Bangladesh">Bangladesh</option>
                                                        <option value="Barbados">Barbados</option>
                                                        <option value="Belarus">Belarus</option>
                                                        <option value="Belgium">Belgium</option>
                                                        <option value="Belize">Belize</option>
                                                        <option value="Benin">Benin</option>
                                                        <option value="Bermuda">Bermuda</option>
                                                        <option value="Bhutan">Bhutan</option>
                                                        <option value="Bolivia, Plurinational State of">Bolivia,
                                                            Plurinational State of</option>
                                                        <option value="Bosnia and Herzegovina">Bosnia and Herzegovina
                                                        </option>
                                                        <option value="Botswana">Botswana</option>
                                                        <option value="Bouvet Island">Bouvet Island</option>
                                                        <option value="Brazil">Brazil</option>
                                                        <option value="British Indian Ocean Territory">British Indian
                                                            Ocean Territory</option>
                                                        <option value="Brunei Darussalam">Brunei Darussalam</option>
                                                        <option value="Bulgaria">Bulgaria</option>
                                                        <option value="Burkina Faso">Burkina Faso</option>
                                                        <option value="Burundi">Burundi</option>
                                                        <option value="Cabo Verde">Cabo Verde</option>
                                                        <option value="Cambodia">Cambodia</option>
                                                        <option value="Cameroon">Cameroon</option>
                                                        <option value="Canada">Canada</option>
                                                        <option value="Cayman Islands">Cayman Islands</option>
                                                        <option value="Central African Republic">Central African
                                                            Republic</option>
                                                        <option value="Chad">Chad</option>
                                                        <option value="Chile">Chile</option>
                                                        <option value="China">China</option>
                                                        <option value="Christmas Island">Christmas Island</option>
                                                        <option value="Cocos (Keeling) Islands">Cocos (Keeling) Islands
                                                        </option>
                                                        <option value="Colombia">Colombia</option>
                                                        <option value="Comoros">Comoros</option>
                                                        <option value="Congo">Congo</option>
                                                        <option value="Congo, The Democratic Republic Of">Congo, The
                                                            Democratic Republic Of</option>
                                                        <option value="Cook Islands">Cook Islands</option>
                                                        <option value="Costa Rica">Costa Rica</option>
                                                        <option value="Cote d&#039;Ivoire">Cote d&#039;Ivoire</option>
                                                        <option value="Croatia">Croatia</option>
                                                        <option value="Cyprus">Cyprus</option>
                                                        <option value="Czechia">Czechia</option>
                                                        <option value="Denmark">Denmark</option>
                                                        <option value="Djibouti">Djibouti</option>
                                                        <option value="Dominica">Dominica</option>
                                                        <option value="Dominican Republic">Dominican Republic</option>
                                                        <option value="Ecuador">Ecuador</option>
                                                        <option value="Egypt">Egypt</option>
                                                        <option value="El Salvador">El Salvador</option>
                                                        <option value="Equatorial Guinea">Equatorial Guinea</option>
                                                        <option value="Eritrea">Eritrea</option>
                                                        <option value="Estonia">Estonia</option>
                                                        <option value="Eswatini">Eswatini</option>
                                                        <option value="Ethiopia">Ethiopia</option>
                                                        <option value="Falkland Islands (Malvinas)">Falkland Islands
                                                            (Malvinas)</option>
                                                        <option value="Faroe Islands">Faroe Islands</option>
                                                        <option value="Fiji">Fiji</option>
                                                        <option value="Finland">Finland</option>
                                                        <option value="France">France</option>
                                                        <option value="French Guiana">French Guiana</option>
                                                        <option value="French Polynesia">French Polynesia</option>
                                                        <option value="French Southern Territories">French Southern
                                                            Territories</option>
                                                        <option value="Gabon">Gabon</option>
                                                        <option value="Gambia">Gambia</option>
                                                        <option value="Georgia">Georgia</option>
                                                        <option value="Germany">Germany</option>
                                                        <option value="Ghana">Ghana</option>
                                                        <option value="Gibraltar">Gibraltar</option>
                                                        <option value="Greece">Greece</option>
                                                        <option value="Greenland">Greenland</option>
                                                        <option value="Grenada">Grenada</option>
                                                        <option value="Guadeloupe">Guadeloupe</option>
                                                        <option value="Guam">Guam</option>
                                                        <option value="Guatemala">Guatemala</option>
                                                        <option value="Guernsey">Guernsey</option>
                                                        <option value="Guinea">Guinea</option>
                                                        <option value="Guinea-Bissau">Guinea-Bissau</option>
                                                        <option value="Guyana">Guyana</option>
                                                        <option value="Haiti">Haiti</option>
                                                        <option value="Heard Island and McDonald Islands">Heard Island
                                                            and McDonald Islands</option>
                                                        <option value="Holy See (Vatican City State)">Holy See (Vatican
                                                            City State)</option>
                                                        <option value="Honduras">Honduras</option>
                                                        <option value="Hong Kong">Hong Kong</option>
                                                        <option value="Hungary">Hungary</option>
                                                        <option value="Iceland">Iceland</option>
                                                        <option value="India">India</option>
                                                        <option value="Indonesia">Indonesia</option>
                                                        <option value="Iraq">Iraq</option>
                                                        <option value="Ireland">Ireland</option>
                                                        <option value="Isle of Man">Isle of Man</option>
                                                        <option value="Israel">Israel</option>
                                                        <option value="Italy">Italy</option>
                                                        <option value="Jamaica">Jamaica</option>
                                                        <option value="Japan">Japan</option>
                                                        <option value="Jersey">Jersey</option>
                                                        <option value="Jordan">Jordan</option>
                                                        <option value="Kazakhstan">Kazakhstan</option>
                                                        <option value="Kenya">Kenya</option>
                                                        <option value="Kiribati">Kiribati</option>
                                                        <option value="Korea, Republic of">Korea, Republic of</option>
                                                        <option value="Kuwait">Kuwait</option>
                                                        <option value="Kyrgyzstan">Kyrgyzstan</option>
                                                        <option value="Lao People&#039;s Democratic Republic">Lao
                                                            People&#039;s Democratic Republic</option>
                                                        <option value="Latvia">Latvia</option>
                                                        <option value="Lebanon">Lebanon</option>
                                                        <option value="Lesotho">Lesotho</option>
                                                        <option value="Liberia">Liberia</option>
                                                        <option value="Libya">Libya</option>
                                                        <option value="Liechtenstein">Liechtenstein</option>
                                                        <option value="Lithuania">Lithuania</option>
                                                        <option value="Luxembourg">Luxembourg</option>
                                                        <option value="Macau">Macau</option>
                                                        <option value="Madagascar">Madagascar</option>
                                                        <option value="Malawi">Malawi</option>
                                                        <option value="Malaysia">Malaysia</option>
                                                        <option value="Maldives">Maldives</option>
                                                        <option value="Mali">Mali</option>
                                                        <option value="Malta">Malta</option>
                                                        <option value="Marshall Islands">Marshall Islands</option>
                                                        <option value="Martinique">Martinique</option>
                                                        <option value="Mauritania">Mauritania</option>
                                                        <option value="Mauritius">Mauritius</option>
                                                        <option value="Mayotte">Mayotte</option>
                                                        <option value="Mexico">Mexico</option>
                                                        <option value="Micronesia, Federated States of">Micronesia,
                                                            Federated States of</option>
                                                        <option value="Moldova, Republic of">Moldova, Republic of
                                                        </option>
                                                        <option value="Monaco">Monaco</option>
                                                        <option value="Mongolia">Mongolia</option>
                                                        <option value="Montenegro">Montenegro</option>
                                                        <option value="Montserrat">Montserrat</option>
                                                        <option value="Morocco">Morocco</option>
                                                        <option value="Mozambique">Mozambique</option>
                                                        <option value="Myanmar">Myanmar</option>
                                                        <option value="Namibia">Namibia</option>
                                                        <option value="Nauru">Nauru</option>
                                                        <option value="Nepal">Nepal</option>
                                                        <option value="Netherlands">Netherlands</option>
                                                        <option value="New Caledonia">New Caledonia</option>
                                                        <option value="New Zealand">New Zealand</option>
                                                        <option value="Nicaragua">Nicaragua</option>
                                                        <option value="Niger">Niger</option>
                                                        <option value="Nigeria">Nigeria</option>
                                                        <option value="Niue">Niue</option>
                                                        <option value="Norfolk Island">Norfolk Island</option>
                                                        <option value="Northern Mariana Islands">Northern Mariana
                                                            Islands</option>
                                                        <option value="North Macedonia">North Macedonia</option>
                                                        <option value="Norway">Norway</option>
                                                        <option value="Oman">Oman</option>
                                                        <option value="Pakistan">Pakistan</option>
                                                        <option value="Palau">Palau</option>
                                                        <option value="Palestine, State of">Palestine, State of</option>
                                                        <option value="Panama">Panama</option>
                                                        <option value="Papua New Guinea">Papua New Guinea</option>
                                                        <option value="Paraguay">Paraguay</option>
                                                        <option value="Peru">Peru</option>
                                                        <option value="Philippines">Philippines</option>
                                                        <option value="Pitcairn">Pitcairn</option>
                                                        <option value="Poland">Poland</option>
                                                        <option value="Portugal">Portugal</option>
                                                        <option value="Puerto Rico">Puerto Rico</option>
                                                        <option value="Qatar">Qatar</option>
                                                        <option value="Romania">Romania</option>
                                                        <option value="Russian Federation">Russian Federation</option>
                                                        <option value="Rwanda">Rwanda</option>
                                                        <option value="Saint Barthelemy">Saint Barthelemy</option>
                                                        <option value="Saint Helena, Ascension and Tristan da Cunha">
                                                            Saint Helena, Ascension and Tristan da Cunha</option>
                                                        <option value="Saint Kitts and Nevis">Saint Kitts and Nevis
                                                        </option>
                                                        <option value="Saint Lucia">Saint Lucia</option>
                                                        <option value="Saint Martin (French part)">Saint Martin (French
                                                            part)</option>
                                                        <option value="Saint Pierre and Miquelon">Saint Pierre and
                                                            Miquelon</option>
                                                        <option value="Saint Vincent and the Grenadines">Saint Vincent
                                                            and the Grenadines</option>
                                                        <option value="Samoa">Samoa</option>
                                                        <option value="San Marino">San Marino</option>
                                                        <option value="Sao Tome and Principe">Sao Tome and Principe
                                                        </option>
                                                        <option value="Saudi Arabia">Saudi Arabia</option>
                                                        <option value="Senegal">Senegal</option>
                                                        <option value="Serbia">Serbia</option>
                                                        <option value="Seychelles">Seychelles</option>
                                                        <option value="Sierra Leone">Sierra Leone</option>
                                                        <option value="Singapore">Singapore</option>
                                                        <option value="Slovakia">Slovakia</option>
                                                        <option value="Slovenia">Slovenia</option>
                                                        <option value="Solomon Islands">Solomon Islands</option>
                                                        <option value="Somalia">Somalia</option>
                                                        <option value="South Africa">South Africa</option>
                                                        <option value="South Georgia and the South Sandwich Islands">
                                                            South Georgia and the South Sandwich Islands</option>
                                                        <option value="Spain">Spain</option>
                                                        <option value="Sri Lanka">Sri Lanka</option>
                                                        <option value="Suriname">Suriname</option>
                                                        <option value="Svalbard and Jan Mayen">Svalbard and Jan Mayen
                                                        </option>
                                                        <option value="Sweden">Sweden</option>
                                                        <option value="Switzerland">Switzerland</option>
                                                        <option value="Taiwan">Taiwan</option>
                                                        <option value="Tajikistan">Tajikistan</option>
                                                        <option value="Tanzania, United Republic of">Tanzania, United
                                                            Republic of</option>
                                                        <option value="Thailand">Thailand</option>
                                                        <option value="Timor-Leste">Timor-Leste</option>
                                                        <option value="Togo">Togo</option>
                                                        <option value="Tokelau">Tokelau</option>
                                                        <option value="Tonga">Tonga</option>
                                                        <option value="Trinidad and Tobago">Trinidad and Tobago</option>
                                                        <option value="Tunisia">Tunisia</option>
                                                        <option value="Turkey">Turkey</option>
                                                        <option value="Turkmenistan">Turkmenistan</option>
                                                        <option value="Turks and Caicos Islands">Turks and Caicos
                                                            Islands</option>
                                                        <option value="Tuvalu">Tuvalu</option>
                                                        <option value="Uganda">Uganda</option>
                                                        <option value="Ukraine">Ukraine</option>
                                                        <option value="United Arab Emirates">United Arab Emirates
                                                        </option>
                                                        <option value="United Kingdom">United Kingdom</option>
                                                        <option value="United States Minor Outlying Islands">United
                                                            States Minor Outlying Islands</option>
                                                        <option value="Uruguay">Uruguay</option>
                                                        <option value="Uzbekistan">Uzbekistan</option>
                                                        <option value="Vanuatu">Vanuatu</option>
                                                        <option value="Venezuela, Bolivarian Republic of">Venezuela,
                                                            Bolivarian Republic of</option>
                                                        <option value="Viet Nam">Viet Nam</option>
                                                        <option value="Virgin Islands, Britis">Virgin Islands, Britis
                                                        </option>
                                                        <option value="Virgin Islands, U.S.">Virgin Islands, U.S.
                                                        </option>
                                                        <option value="Wallis and Futuna">Wallis and Futuna</option>
                                                        <option value="Western Sahara">Western Sahara</option>
                                                        <option value="Yemen">Yemen</option>
                                                        <option value="Zambia">Zambia</option>
                                                        <option value="Zimbabwe">Zimbabwe</option>
                                                    </select>
                                                </div>
                                            </div>
                                            <!-- province/region field -->
                                            <div class="form-group">
                                                <label for="form-p0rovince/region-field"
                                                    class="sr-only">Province/Region</label>
                                                <div class="input-group">
                                                    <div class="input-group-addon"><span
                                                            class="glyphicon glyphicon-tree-deciduous"></span></div>
                                                    <input type="tel" class="form-control"
                                                        id="form-province/region-field" value=""
                                                        placeholder="Province/Region">
                                                </div>
                                            </div>
                                            <!-- nature of inquiry -->
                                            <div
                                                class="inline-material-icon-done_all form-item form-type-select form-item-natureinquiry form-no-label mb-4">
                                                <div class="input-group">
                                                    <div class="input-group-addon">
                                                        <span class="glyphicon glyphicon-question-sign"></span>
                                                    </div>
                                                    <select class="inline-expand-icon form-select required form-control"
                                                        data-drupal-selector="edit-natureinquiry"
                                                        data-msg-required="Nature of Inquiry field is required."
                                                        id="edit-natureinquiry" name="natureInquiry" required="required"
                                                        aria-required="true">
                                                        <option value="">Nature of Inquiry</option>
                                                        <option value="Product and Solution Sales">Product and Solution
                                                            Sales</option>
                                                        <option value="Information Security and Compliance">Information
                                                            Security and Compliance</option>
                                                        <option value="Product Training">Product Training</option>
                                                        <option value="Other">Other</option>
                                                    </select>
                                                </div>
                                            </div>
                                            <!-- comments -->
                                            <div
                                                class="inline-material-icon-sort form-item form-type-textarea form-item-comments nico-v3-filed-item">
                                                <label for="edit-comments">Comments</label>
                                                <div class="form-textarea-wrapper">
                                                    <textarea data-drupal-selector="edit-comments" id="edit-comments"
                                                        name="comments" rows="3"
                                                        class="form-textarea form-control resize-vertical"></textarea>
                                                </div>
                                            </div>
                                            <div class="checkbox">
                                                <label>
                                                    <input type="checkbox" id="checkbox-form1"> NICO may send me news &
                                                    updates via email.
                                                </label>
                                            </div>
                                            <div class="checkbox">
                                                <label>
                                                    <input type="checkbox" id="checkbox-form"> I agree to the Terms and
                                                    Privacy Notice.
                                                </label>
                                                <!-- <div id="term-field" class="well">
                                                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aenean
                                                        ut orci quam. Nam vel ligula et mi commodo tincidunt. Cras mi
                                                        ex, mollis eu magna eu, iaculis dignissim sapien. Donec et arcu
                                                        malesuada, molestie erat in, tempor quam.</p>
                                                </div> -->
                                            </div>
                                            <button type="submit" class="btn btn-default">Submit</button>
                                        </form>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="container" style="margin-top: 60px; margin-bottom: 80px;">
                <div class="clearfix text-formatted">
                    <h4>Send a message and we will respond right away!</h4>
                    <p>
                        + 234 201 515 2730<br>
                        + 234 201 515 2731<br>
                        + 234 201 515 2732<br>
                        + 234 201 515 2733<br>
                        + 234 201 515 2734<br>
                        + 234 903 137 1587
                    </p>
                    <p>
                        <a href="mailto:info@firstcentralcreditbureau.com">info@firstcentralcreditbureau.com</a><br>
                        <a
                            href="mailto:clientsupport@firstcentralcreditbureau.com">clientsupport@firstcentralcreditbureau.com</a>
                    </p>

                    <h4>Head Office</h4>
                    <p>
                        37A Raymond Njoku Street, Ikoyi, Lagos<br>
                        +234 817 837 7643, +234 903 137 1587
                    </p>

                    <h4>Abuja Office</h4>
                    <p>
                        1 Rima Street, Maitama, Abuja
                    </p>

                    <h4>Abuja Contact Number</h4>
                    <p>
                        +234 909 114 1981
                    </p>

                </div>
            </div>
        </main>
    </asp:Content>
    <asp:Content ID="Content4" ContentPlaceHolderID="Scripts" Runat="Server">
        <script>

            document.getElementById("term-field").style.display = "none";
            document.getElementById("checkbox-form").onclick = function () {
                if (document.getElementById("checkbox-form").checked) {
                    document.getElementById("term-field").style.display = "block";
                } else {
                    document.getElementById("term-field").style.display = "none";
                }
            }
        </script>
    </asp:Content>