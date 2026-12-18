<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="B2CAdmin.aspx.cs" Inherits="B2CAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script type="text/javascript" src='https://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.8.3.min.js'></script>
<script type="text/javascript" src='https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/js/bootstrap.min.js'></script>
    <style>
      
        body {
  font: 18px/1.5 sans-serif;
  padding: 1rem;
}

dt {
  font-weight: bold;
}

dl {
  margin-bottom: 50px;
}

#bug:target {
  outline: 4px solid #ccc;
}

/**
 * tab panel widget
 */
.tabPanel-widget {
  position: relative;  /* containing block for headings (top:0) */
}

.tabPanel-widget > div{
    background-color: #fff !important;
}
/**
 * because labels come first in source order - we use z-index to move them in front of the headings
 */
.tabPanel-widget > label {
  position: absolute;
  z-index: 1;
}

/**
 * labels and headings must share same values so grouping declarations in this rule prevents async edits (risk of breakage)
 * line-height == height -> vertical centering
 * the width dictates the offset for all headings but the first one: left offset = width * number of previous heading(s)
 * note that width and offset of label/heading pair can be customized if necessary
 */

.tabPanel-widget > label,
.tabPanel-widget > h2 {
  font-size: 1.1em;
  width: 9em;
  height: 2em;
  line-height: 2em;
  border-radius: 5px;
}

/**
 * position:relative is for the markers (the down arrow in tabs)
 */
.tabPanel-widget > h2 {
  position: relative;
  margin: 0;
  text-align: center;
  background: orange;
  color: #fff;
  border-radius: 5px;
}

.tabPanel-widget > label {
  border-right: 1px solid #fff;  
  border-radius: 5px;
}

/**
 * all first level labels and headings after the very first ones 
 */
.tabPanel-widget > label ~ label,
.tabPanel-widget > h2 ~ h2 {
  position: absolute;
  top: 0;
}


/**
 * We target all the label/heading pairs
 * we increment the :nth-child() params by 4 as well as the left value (according to "tab" width)
 */

.tabPanel-widget label:nth-child(1),
.tabPanel-widget h2:nth-child(3) {
  left: 0em;
}

.tabPanel-widget label:nth-child(5),
.tabPanel-widget h2:nth-child(7) {
  left: 9em;
}

.tabPanel-widget label:nth-child(9),
.tabPanel-widget h2:nth-child(11) {
  left: 18em;
}

/**
 * we visually hide all the panels
 * https://developer.yahoo.com/blogs/ydn/clip-hidden-content-better-accessibility-53456.html
 */
.tabPanel-widget input + h2 + div {
  position: absolute !important;
  clip: rect(1px, 1px, 1px, 1px);
  padding:0 !important;
  border:0 !important;
  height: 1px !important; 
  width: 1px !important; 
  overflow: hidden;
}
/**
 * we reveal a panel depending on which control is selected 
 */
.tabPanel-widget input:checked + h2 + div {
  position: static !important;
  padding: 1em !important;
  height: auto !important; 
  width: auto !important; 
}

/**
 * shows a hand cursor only to pointing device users
 */
.tabPanel-widget label:hover {
  cursor: pointer;
}

.tabPanel-widget > div {
  background: #f0f0f0;
  padding: 1em;
}

/**
 * we hide radio buttons and also remove them from the flow
 */
.tabPanel-widget input[name="tabs"] {
  opacity: 0;
  position: absolute;
}


/** 
 * this is to style the tabs when they get focus (visual cue)
 */



/**
 * reset of the above within the tab panel (for pointing-device users)
 */
.tabPanel-widget:hover h2 {
  outline: none !important;
}

/**
 * visual cue of the selection
 */
.tabPanel-widget input[name="tabs"]:checked + h2 {
  background: #333;
}

/**
 * the marker for tabs (down arrow)
 */
.tabPanel-widget input[name="tabs"]:checked + h2:after {
  content: '';
  margin: auto;
  position: absolute;
  bottom: -10px;
  left: 0;
  right: 0;
  width: 0;
  height: 0;
  border-left: 10px solid transparent;
  border-right: 10px solid transparent;
  border-top: 10px solid #333;
  border-radius: 5px;
}

/**
 * Make it plain/simple below 45em (stack everything)
 */
@media screen and (max-width: 45em) {
  
  /* hide unecessary label/control pairs */
  .tabPanel-widget label,
  .tabPanel-widget input[name="tabs"] {
    display: none;
  }
  
  /* reveal all panels */
  .tabPanel-widget > input + h2 + div {
    display: block !important;
    position: static !important;
    padding: 1em !important;
    height: auto !important; 
    width: auto !important; 
  }
  
  /* "unstyle" the heading */
  .tabPanel-widget h2 {
    width: auto;
    position: static !important;
    background: #999 !important;
  }
  
  /* "kill" the marker */
  .tabPanel-widget h2:after {
    display: none !important;
  }

}
.modal-dialog{
    max-width: 700px !important;
}
.form-control{
    border: 1px solid #ccc;
    padding-left: 10px;
}
    </style>
    <script type="text/javascript">
        var initModal;
        var oneOffInitModal;
        function ViewModal() {
            initModal = 1;
        }

        function ViewOneOffModal(){
          oneOffInitModal  =1;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="modal" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="breadcrumb" Runat="Server">
     <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
        <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
        <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Subscription Management</li>
    </ol>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="body" Runat="Server">

    <div class="row">
        <div class="col-12">
                 <div class="tabPanel-widget">
    <label for="tab-1" tabindex="0"></label>
      <input id="tab-1" type="radio" name="tabs" checked="true" aria-hidden="true">
    <h2>Subscription Plan</h2>
    <div>
                 <div class="card my-4">
                <div class="card-header p-0 position-relative mt-n4 mx-3 z-index-2">
                    <div class="bg-gradient-warning shadow-dark border-radius-lg pt-4 pb-3">
                        <h6 class="text-white text-capitalize ps-3">Subscription Management</h6>
                    </div>
                </div>
                <div class="card-body px-0 pb-2 mx-3">
                    <div runat="server" id="divDangerAlert" visible="false" class="alert alert-danger align-content-center text-white">
                            This alert box could indicate a dangerous or potentially negative action.
                             </div>
                    <div class="table-responsive p-0">
                         <asp:Repeater ID="rptLoadSubscriber" runat="server" OnItemDataBound="rptLoadSubscriber_ItemDataBound">
                            <HeaderTemplate>
                        <table class="table table-responsive mb-0">
                            <thead>
                                <tr>
                                    <th class="text-uppercase text-secondary text-sm font-weight-bolder text-center">Package ID</th>
                                    <th class="text-uppercase text-secondary text-sm font-weight-bolder text-center">Package Name</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder">Report Description</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder">Volume</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder">Duration</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder">Price</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder">Insertion Date</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder"> 
                                    <asp:Button ID="btnAddNew" class="btn btn-danger" runat="server" Text=" Add New" OnClick="PopModal" data-bs-toggle="modal" data-bs-target="#staticBackdrop" /></th>
                                </tr>
                            </thead>
                            </HeaderTemplate>
    <ItemTemplate>
                            <tbody>
                                <tr>
                                    <th scope="row" class="text-center"><asp:Label ID="lblpackageID" runat="server" Visible="true" Text='<%# Eval("packageID") %>' /></th>
                                    <td class="text-center"><asp:Label ID="lblpackageName" runat="server" Text='<%# Eval("packageName")%>' /></td>
                        <td class="text-center"><asp:Label ID="lblreportDescription" runat="server" Text='<%# Eval("reportDescription") %>' /></td>    
                        <td class="text-center"> <asp:Label ID="lblreportVolume" runat="server" Text='<%# Eval("reportVolume") %>' /></td>
						<td class="text-center"> <asp:Label ID="lblduration" runat="server" Text='<%# Eval("duration") %>' /></td>
                        <td class="text-center"> <asp:Label ID="lblprice" runat="server" Text='<%# Eval("price") %>' /></td>
                       <td class="text-center"> <asp:Label ID="lblinsertionDate" runat="server" Visible="true" Text='<%# Eval("insertionDate", "{0:dd/MM/yyyy}") %>' /></td>
                    <td style="display:none;" class="text-center"> <asp:Label ID="lbliTracker" runat="server" Text='<%# Eval("iTracker") %>' /></td>
						<td class="text-center" style="display:none;" > <asp:Label ID="lblfraudAlert" runat="server" Text='<%# Eval("fraudAlerting") %>' /></td>
                        <td class="text-center" style="display:none;" > <asp:Label ID="lblreportHistory" runat="server" Text='<%# Eval("reportHistory") %>' /></td>

                        <td style="display:none;" class="text-center"> <asp:Label ID="commercialBasicReport" runat="server" Text='<%# Eval("commercialBasicReport") %>' /></td>
                        <td style="display:none;" class="text-center"> <asp:Label ID="commercialDetailedReport" runat="server" Text='<%# Eval("commercialDetailedReport") %>' /></td>
                        <td style="display:none;" class="text-center"> <asp:Label ID="directorshipBasicReport" runat="server" Text='<%# Eval("directorshipBasicReport") %>' /></td>
                        <td style="display:none;" class="text-center"> <asp:Label ID="directorShipDetailedReport" runat="server" Text='<%# Eval("directorShipDetailedReport") %>' /></td> 

                        <td style="display:none;" class="text-center"> <asp:Label ID="verificationReport" runat="server" Text='<%# Eval("verificationReport") %>' /></td>
                        <td style="display:none;" class="text-center"> <asp:Label ID="snapCheck" runat="server" Text='<%# Eval("snapCheck") %>' /></td>
                        <td style="display:none;" class="text-center"> <asp:Label ID="consumerDetailedRepor" runat="server" Text='<%# Eval("consumerDetailedRepor") %>' /></td> 
                        <td style="display:none;" class="text-center"> <asp:Label ID="xScoreDeailedReport" runat="server" Text='<%# Eval("xScoreDeailedReport") %>' /></td> 
                        
                        <td style="display:none;" class="text-center"> <asp:Label ID="sevenDays" runat="server" Text='<%# Eval("sevenDaysFree") %>' /></td> 
                        <td style="display:none;" class="text-center"> <asp:Label ID="accountType_tbl" runat="server" Text='<%# Eval("accountType") %>' /></td> 

                <td class="text-center"> <asp:Button id="btnEdit" runat="server"  data-bs-toggle="modal" data-bs-target="#staticBackdrop"  class="btn btn-primary" Text="Edit !!!!!!" CommandName="pop" OnClick="GetValue"/></td>
                                </tr>
                            </tbody>
                        </ItemTemplate>
    <FooterTemplate>
        </table>
    </FooterTemplate>
                             </asp:Repeater>
                    </div>
                </div>
                <div class="card-footer">
                    
                </div>
            </div>

    </div>
    
    <label for="tab-2" tabindex="0"></label>
    <input id="tab-2" type="radio" name="tabs" aria-hidden="true">
    <h2>One Off Price</h2>
    <div class="card my-4" style="width: 50%;">
                <div class="card-header p-0 position-relative mt-n4 mx-3 z-index-2">
                    <div class="bg-gradient-warning shadow-dark border-radius-lg pt-4 pb-3">
                        <h6 class="text-white text-capitalize ps-3">One Off Price</h6>
                    </div>
                </div>

                <div class="card-body px-0 pb-2 mx-3">
                    <div runat="server" id="oneOffdivDangerAlert" visible="false" class="alert alert-danger align-content-center text-white">
                            This alert box could indicate a dangerous or potentially negative action.
                             </div>
                    <div class="table-responsive p-0">
                         <asp:Repeater ID="rptLoadOneOff" runat="server" OnItemDataBound="oneOffrptLoad_ItemDataBound">
                            <HeaderTemplate>
                        <table class="table table-responsive mb-0">
                            <thead>
                                <tr>
                                    <th class="text-uppercase text-secondary text-sm font-weight-bolder text-center">Package ID</th>
                                    <th class="text-uppercase text-secondary text-sm font-weight-bolder text-center">Type</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder">Report Description</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder">Volume</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder">Price</th>
                                    <th class="text-center text-uppercase text-secondary text-sm font-weight-bolder">Insertion Date</th>
                                </tr>
                            </thead>
                            </HeaderTemplate>
    <ItemTemplate>
                            <tbody>
                                <tr>
                                    <th scope="row" class="text-center"><asp:Label ID="oneOffID" runat="server" Visible="true" Text='<%# Eval("rowID") %>' /></th>

                                    <td class="text-center"><asp:Label ID="oneOffPackageName" runat="server" Text='<%# Eval("accountType")%>' /></td>

                        <td class="text-center"><asp:Label ID="oneOffreportDescription" runat="server" Text='<%# Eval("reportDescription") %>' /></td>  

                        <td class="text-center"> <asp:Label ID="oneOffreportVolume" runat="server" Text='<%# Eval("numberofReport") %>' /></td>
                        
                        <td class="text-center"> <asp:Label ID="oneOffprice" runat="server" Text='<%# Eval("price") %>' /></td>

                       <td class="text-center"> <asp:Label ID="oneOffinsertionDate" runat="server" Visible="true" Text='<%# Eval("insertionDate", "{0:dd/MM/yyyy}") %>' /></td>

                       <td style="display:none;" class="text-center"> <asp:Label ID="oneOffcommercialBasicReport" runat="server" Text='<%# Eval("commercialBasicReport") %>' /></td>
                        <td style="display:none;" class="text-center"> <asp:Label ID="oneOffcommercialDetailedReport" runat="server" Text='<%# Eval("commercialDetailedReport") %>' /></td>
                        <td style="display:none;" class="text-center"> <asp:Label ID="oneOffdirectorshipBasicReport" runat="server" Text='<%# Eval("directorshipBasicReport") %>' /></td>
                        <td style="display:none;" class="text-center"> <asp:Label ID="oneOffdirectorShipDetailedReport" runat="server" Text='<%# Eval("directorShipDetailedReport") %>' /></td> 

                        <td style="display:none;" class="text-center"> <asp:Label ID="oneOffverificationReport" runat="server" Text='<%# Eval("verificationReport") %>' /></td>

                        <td style="display:none;" class="text-center"> <asp:Label ID="oneOffsnapCheck" runat="server" Text='<%# Eval("snapCheck") %>' /></td>

                        <td style="display:none;" class="text-center"> <asp:Label ID="consumerDetailedRepor" runat="server" Text='<%# Eval("consumerDetailedRepor") %>' /></td>

                        <td style="display:none;" class="text-center"> <asp:Label ID="oneOffxScoreDeailedReport" runat="server" Text='<%# Eval("xScoreDeailedReport") %>' /></td> 
                        
                        <td style="display:none;" class="text-center"> <asp:Label ID="oneOffaccountType_tbl" runat="server" Text='<%# Eval("accountType") %>' /></td> 

                        <td style="display:none;" class="text-center"> <asp:Label ID="oneOffsevenDays" runat="server" Text='<%# Eval("sevenDaysFree") %>' /></td> 

                <td class="text-center"> <asp:Button id="oneOffbtnEdit" runat="server"  data-bs-toggle="modal" data-bs-target="#oneOffstaticBackdrop"  class="btn btn-primary" Text="Edit !!!!!!" CommandName="pop" OnClick="GetOneOffValue"/></td>

                                </tr>
                            </tbody>
                        </ItemTemplate>
    <FooterTemplate>
        </table>
    </FooterTemplate>
                             </asp:Repeater>
                    </div>
                </div>

    </div>
    
  </div>
        </div>
        </div>
<!-- Modal Add New -->
<div class="modal viewModal fade" id="staticBackdrop" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
		<div id="lblModalHeader" runat="server">Add New Subscription Plan</div> 
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
       <div id="popup" class="modal-box" style="width:600px !important;">
                        <div class="row register-form">
                            <div class="col-md-6">
                                <asp:Label ID="lblPackageID" Visible="false" runat="server" Text="Label"></asp:Label>
                                <div class="form-group">
                                    Package Name:
                                    <asp:TextBox ID="txtPackageName" runat="server" class="form-control" placeholder="Package Name *" ></asp:TextBox>
                                </div><br />
                                <div class="form-group">
                                    Price:
                                    <asp:TextBox ID="txtPrice" onkeypress="return ValidNumeric()" runat="server" class="form-control" placeholder="Price*"></asp:TextBox>
                                </div> <br />
                                <div class="form-group">
                                    <asp:RadioButton ID="radLimited" Checked="true" ToolTip="Click Me!!!" name="accountType" class="accountType" Text="Limited" GroupName="ReportVolume" runat="server" /> 
                                    <asp:RadioButton name="accountType" GroupName="ReportVolume" class="accountType"  ID="radUnlimited" Text="Unlimited" runat="server" />
                                </div><br />
                                <div class="form-group">
                                    <asp:TextBox ID="txtReportVolume" onkeypress="return ValidNumeric()"  class="form-control hide" placeholder="Report Volume *" runat="server"></asp:TextBox>
                                    
                                </div><br />
                                
                                <div class="form-group">
                                  Select Duration in Months
                                    <asp:DropDownList ID="txtDuration"  placeholder="Duration in months *" class="form-control" value="Select Duration in Months"  runat="server">
                                        <asp:listitem  value="1">1</asp:listitem>
                                         <asp:listitem  value="2">2</asp:listitem>
                                         <asp:listitem value="3">3</asp:listitem>
                                         <asp:listitem  value="4">4</asp:listitem>
                                         <asp:listitem  value="5">5</asp:listitem>
                                        <asp:listitem value="6">6</asp:listitem>
                                         <asp:listitem value="7">7</asp:listitem>
                                         <asp:listitem  value="8">8</asp:listitem>
                                         <asp:listitem  value="9">9</asp:listitem>
                                         <asp:listitem  value="10">10</asp:listitem>
                                         <asp:listitem  value="11">11</asp:listitem>
                                         <asp:listitem  value="12">12</asp:listitem>
                                    </asp:DropDownList>
                                </div><br />
              
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    Report Description:
                                    <asp:TextBox ID="txtReportDescription" class="form-control" TextMode="MultiLine"   placeholder="Report Description *"  runat="server"></asp:TextBox>
                                </div>
                                <br />

                                
                                <div class="form-group">
                                  <asp:Label style="display:none;" ID="accountType_lbl" runat="server" Text="Label"></asp:Label>
                                  <asp:RadioButton ID="personal_check" Checked="true" ToolTip="Click Me!!!" name="accountType" class="accountType" Text="Personal" GroupName="account_type" runat="server"  /> 

                                  <asp:RadioButton name="accountType" GroupName="account_type" class="accountType"  ID="corporate_check" Text="Corporate" runat="server" />
                              </div><br />

                                <div ID="personal_report" runat="server">
                                  <div class="form-group">
                                    <asp:Label style="display:none;" ID="verification_report_lbl" runat="server" Text="Label"></asp:Label>
                                   <asp:CheckBox ID="verification_report" Text="KYC" runat="server" Checked="false"/>
                                  </div>
                                  <div class="form-group">
                                    <asp:Label style="display:none;" ID="snap_check_lbl" runat="server" Text="Label"></asp:Label>
                                    <asp:CheckBox ID="snap_check" Text="Snapcheck" runat="server" Checked="false"/>
                                  </div>
                                  <div class="form-group">
                                    <asp:Label style="display:none;" ID="consumer_detailed_lbl" runat="server" Text="Label"></asp:Label>
                                    <asp:CheckBox ID="consumer_detailed" Text="Consumer Detailed Report" runat="server" Checked="false"/>
                                  </div>
                                  <div class="form-group">
                                    <asp:Label style="display:none;" runat="server" Text="Label" ID="x_score_lbl"></asp:Label>
                                    <asp:CheckBox ID="x_score" Text="X-SCORE detailed report" runat="server" Checked="false"/>
                                  </div>
                                </div>

                                <div ID="corporate_report" style="display: none;" runat="server">
                                  <div class="form-group">
                                    <asp:Label style="display:none;" runat="server" Text="Label" ID="commercialBasicReport_lbl" ></asp:Label>
                                   <asp:CheckBox ID="comm_basic_report" Text="Commercial Basic Report" runat="server" Checked="false"/>
                                </div>

                                  <div class="form-group">
                                    <asp:Label style="display:none;" runat="server" Text="Label" ID="commercialDetailedReport_lbl" ></asp:Label>
                                   <asp:CheckBox ID="comm_detailed_report" Text="Commercial Detailed Report" runat="server" Checked="false"/>
                                </div>
                                <div class="form-group">
                                  
                                  <asp:Label style="display:none;" runat="server" Text="Label" ID="directorshipBasicReport_lbl"></asp:Label>
                                   <asp:CheckBox ID="dir_basic_report" Text="Directorship Basic Report" runat="server" Checked="false"/>
                                </div>
                                <div class="form-group">
                                    <asp:Label style="display:none;" runat="server" Text="Label" ID="directorShipDetailedReport_lbl"></asp:Label>
                                  <asp:CheckBox ID="dir_detailed_report" Text="Directorship Detailed Report" runat="server" Checked="false"/>
                                </div>
                                </div>

                                <div class="form-group">
                                  <asp:Label style="display:none;" runat="server" Text="Label" ID="sevenDays_lbl"></asp:Label>
                                  <asp:CheckBox ID="sevenDays" Text="Seven Days Free" runat="server" Checked="false"/>
                                </div>
                                
                            </div>
                            
                        </div>

                        <script>
                          $(document).ready(function(){ 
                            $('#corporate_check').click(function(){
                              $('#corporate_report').show();
                              $('#personal_report').hide();
                            });

                            $('#personal_check').click(function(){
                              $('#corporate_report').hide();
                              $('#personal_report').show();
                            });

                          })
                        </script>

	</div>
      </div>    
        <div class="modal-footer">
            <div class="">
                <button type="button" id="btnClosePopup" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <asp:Button ID="btnSave" class="btn btn-primary" runat="server" OnClick="btnSave_Click" Text="Save" />
                <asp:Button ID="btnUpdate" runat="server" Text="Update" class="btn btn-primary" OnClick="UpdateRecord" />
            </div>
        </div>
      </div>  
  </div>
</div>

<div class="modal oneOffviewModal fade" id="oneOffstaticBackdrop" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
		<div runat="server">Edit One off Plan</div> 
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
       <div id="popup" class="modal-box" style="width:600px !important;">
                        <div class="row register-form">
                            <div class="col-md-6">
                                <asp:Label ID="oneOfflblPackageIDs" style="display:none;" runat="server" Text="Label"></asp:Label>
                                
                                <asp:TextBox ID="oneOfflblPackageID" onkeypress="return ValidNumeric()" runat="server" style="display:none;" class="form-control" placeholder="Price*"></asp:TextBox>
                                <div class="form-group">
                                    Price:
                                    <asp:TextBox ID="oneOfftxtPrice" onkeypress="return ValidNumeric()" runat="server" class="form-control" placeholder="Price*"></asp:TextBox>
                                </div> <br />
                                
                                <div class="form-group">
                                    Number of Reports:
                                    <asp:TextBox ID="oneOfftxtReportVolume" onkeypress="return ValidNumeric()"  class="form-control hide" placeholder="Report Volume *" runat="server"></asp:TextBox>
                                    
                                </div><br />

                                <div ID="oneOffpersonal_report" runat="server">
                                  <div class="form-group">
                                    <asp:Label style="display:none;" ID="oneOffverification_report_lbl" runat="server" Text="Label"></asp:Label>
                                   <asp:CheckBox ID="oneOffverification_report" Text="KYC" runat="server" Checked="false"/>
                                </div>
                                <div class="form-group">
                                    <asp:Label style="display:none;" ID="oneOffsnap_check_lbl" runat="server" Text="Label"></asp:Label>
                                   <asp:CheckBox ID="oneOffsnap_check" Text="Snapcheck" runat="server" Checked="false"/>
                                </div>

                                <div class="form-group">
                                    <asp:Label style="display:none;" ID="oneOffconsumer_detailed_lbl" runat="server" Text="Label"></asp:Label>
                                  <asp:CheckBox ID="oneOffconsumer_detailed" Text="Consumer Detailed Report" runat="server" Checked="false"/>
                                </div>
                                <div class="form-group">
                                  <asp:Label style="display:none;" runat="server" Text="Label" ID="oneOffx_score_lbl"></asp:Label>
                                <asp:CheckBox ID="oneOffx_score" Text="X-SCORE detailed report" runat="server" Checked="false"/>
                              </div>
                                </div>

                                <div class="form-group">
                                  <asp:Label style="display:none;" runat="server" Text="Label" ID="oneOffsevenDays_lbl"></asp:Label>
                                <asp:CheckBox ID="oneOffsevenDays" Text="Seven Days Free" runat="server" Checked="false"/>
                              </div>

                                <div ID="oneOffcorporate_report" style="display: none;" runat="server">
                                  <div class="form-group">
                                    <asp:Label style="display:none;" runat="server" Text="Label" ID="oneOffcommercialBasicReport_lbl" ></asp:Label>
                                   <asp:CheckBox ID="oneOffcomm_basic_report" Text="Commercial Basic Report" runat="server" Checked="false"/>
                                </div>

                                  <div class="form-group">
                                    <asp:Label style="display:none;" runat="server" Text="Label" ID="oneOffcommercialDetailedReport_lbl" ></asp:Label>
                                   <asp:CheckBox ID="oneOffcomm_detailed_report" Text="Commercial Detailed Report" runat="server" Checked="false"/>
                                </div>
                                
                                <div class="form-group">
                                  
                                  <asp:Label style="display:none;" runat="server" Text="Label" ID="oneOffdirectorshipBasicReport_lbl"></asp:Label>
                                   <asp:CheckBox ID="oneOffdir_basic_report" Text="Directorship Basic Report" runat="server" Checked="false"/>
                                </div>
                                <div class="form-group">
                                    <asp:Label style="display:none;" runat="server" Text="Label" ID="oneOffdirectorShipDetailedReport_lbl"></asp:Label>
                                  <asp:CheckBox ID="oneOffdir_detailed_report" Text="Directorship Detailed Report" runat="server" Checked="false"/>
                                </div>
                                </div>
              
                            </div>

                            <div class="col-md-6">
                                <div class="form-group">
                                    Report Description:
                                    <asp:TextBox ID="oneOfftxtReportDescription" class="form-control" TextMode="MultiLine"   placeholder="Report Description *"  runat="server"></asp:TextBox>
                                </div>
                                <br />

                                <div class="form-group">
                                  <asp:Label style="display:none;" ID="oneOffaccountType_lbl" runat="server" Text="Label"></asp:Label>

                                  <asp:TextBox ID="oneOfftxtAccountType" class="form-control" placeholder="Report Description *"  runat="server" ReadOnly ="true"></asp:TextBox>
                              </div><br />
                                
                            </div>
                            
                        </div>

	</div>
      </div>    
        <div class="modal-footer">
            <div class="">
                <button type="button" id="oneOffbtnClosePopup" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <asp:Button ID="oneOffbtnUpdate" runat="server" Text="Update" class="btn btn-primary" OnClick="UpdateOneOffRecord" />
            </div>
        </div>
      </div>  
  </div>
</div>

</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="scripts" Runat="Server">

        <script type="text/javascript">
            $(function () {
                $("#btnClosePopup").click(function () {
                    document.getElementById("staticBackdrop").style.display = "none";
                });
    });

    $(function () {
                $("#oneOffbtnClosePopup").click(function () {
                    document.getElementById("oneOffstaticBackdrop").style.display = "none";
                });
    });
        </script>

        <script>


            if (typeof (initModal) != "undefined" && initModal == 1) {
                $('.viewModal').show();
                $(".viewModal").removeClass('fade');
            }

            if (typeof (oneOffInitModal) != "undefined" && oneOffInitModal == 1) {
                $('.oneOffviewModal').show();
                $(".oneOffviewModal").removeClass('fade');
            }
            

            $(document).ready(function () {

                $('#radLimited, #radUnlimited').click(function () {
                    if ($("#radLimited").prop("checked")) {
                        $("#txtReportVolume").removeClass('hide');
                    }
                    else if ($("#radUnlimited").prop("checked")) {
                        $("#txtReportVolume").addClass('hide');
                    }
                });
                $('.accountType').change(function () {
                    if ($("#radLimited").prop("checked")) {
                        $("#txtReportVolume").removeClass('hide');
                    }
                    else if ($("#radUnlimited").prop("checked")) {
                        $("#txtReportVolume").addClass('hide');
                    }
                });
                $('#btnEdit').click(function () {
                    if ($("#radLimited").prop("checked")) {
                        $("#txtReportVolume").removeClass('hide');
                    }
                    else if ($("#radUnlimited").prop("checked")) {
                        $("#txtReportVolume").addClass('hide');
                    }
                });
            });


            $(document).ready(function () {
                $(".search").keyup(function () {
                    var searchTerm = $(".search").val();
                    var listItem = $('.results tbody').children('tr');
                    var searchSplit = searchTerm.replace(/ /g, "'):containsi('")

                    $.extend($.expr[':'], {
                        'containsi': function (elem, i, match, array) {
                            return (elem.textContent || elem.innerText || '').toLowerCase().indexOf((match[3] || "").toLowerCase()) >= 0;
                        }
                    });

                    $(".results tbody tr").not(":containsi('" + searchSplit + "')").each(function (e) {
                        $(this).attr('visible', 'false');
                    });

                    $(".results tbody tr:containsi('" + searchSplit + "')").each(function (e) {
                        $(this).attr('visible', 'true');
                    });

                    var jobCount = $('.results tbody tr[visible="true"]').length;
                    $('.counter').text(jobCount + ' item');

                    if (jobCount == '0') { $('.no-result').show(); }
                    else { $('.no-result').hide(); }
                });
            });

            $(function () {

                var appendthis = ("<div class='modal-overlay js-modal-close'></div>");

                $("a[data-modal-id]").click(function (e) {
                    e.preventDefault();
                    $("body").append(appendthis);
                    $(".modal-overlay").fadeTo(500, 0.7);
                    //$(".js-modalbox").fadeIn(500);
                    var modalBox = $(this).attr('data-modal-id');
                    $("#" + modalBox).fadeIn($(this).data());
                });

                $(".js-modal-close, .modal-overlay").click(function () {
                    $(".modal-box, .modal-overlay").fadeOut(500, function () {
                        $(".modal-overlay").remove();
                    });
                });

                $(window).resize(function () {
                    $(".modal-box").css({
                        top: ($(window).height() - $(".modal-box").outerHeight()) / 2,
                        left: ($(window).width() - $(".modal-box").outerWidth()) / 2
                    });
                });

                $(window).resize();

            });



            function ValidNumeric() {

                var charCode = (event.which) ? event.which : event.keyCode;
                if (charCode >= 48 && charCode <= 57) { return true; }
                else { return false; }
            }
        </script>
 <%--   <script type="text/javascript">
        var myModal = document.getElementById('myModal')
        var myInput = document.getElementById('myInput')

        myModal.addEventListener('shown.bs.modal', function () {
            myInput.focus()
        })

    </script>--%>
    
</asp:Content>

