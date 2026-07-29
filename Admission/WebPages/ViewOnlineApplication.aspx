<%@ Page Title="" Language="C#" Async="true" MasterPageFile="~/MasterPages/AdminMasterPage.master" AutoEventWireup="true" CodeFile="ViewOnlineApplication.aspx.cs" Inherits="WebPages_ViewOnlineApplication" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>



<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <style>
        table.Admingridtable1 {
            font-family: Calibri;
            font-size: 13px;
            font-weight: bold;
            color: #000; /* for data row text */
            border: 1px solid #d6cdd8;
            border-collapse: collapse;
        }

        .Admingridtable1 tr:hover {
            background-color: rgba(255, 255, 255, 0.1);
            cursor: pointer;
        }

        .Admingridtable1 th {
            /*background: linear-gradient(60deg, #a1163a, #2a2e78);*/
           background-color: #40189d;
            color: white;
            font-size: 13px;
            font-family: Calibri;
            font-weight: bold;
        }
    </style>


    <div class="container">
        <br />

        <div class="row">
            <%--<div class="col-md-1"></div>--%>
            <div class="col-md-12" style="text-align: center">
                <div style="border: 4px solid #030203; border-width: initial; border-radius: 12px; padding: 20px; background-color: white; margin-top: 0.5%; box-shadow: 3px 6px 11px 5px #5f2069">
                    <br />
                    <div class="row">
                        <div class="col-md-3"></div>
                        <div class="col-md-7">
                            <h2>View Online Application</h2>
                            <br />
                            <asp:Label ID="Label6" runat="server" Font-Bold="true" CssClass="LabelStyleValidation"></asp:Label>
                        </div>
                        <div class="col-md-4"></div>
                    </div>

                    <asp:Panel ID="panelEdit" runat="server" Visible="false" CssClass="container mt-4">

                        <h4>Edit Online Application</h4>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <asp:Label ID="lblEditAppNo" runat="server" Text="Application Number:" Font-Bold="true" />
                                <asp:Label ID="lblEditAppNoValue" runat="server" Font-Bold="true" CssClass="ms-2" />
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <asp:Label ID="lblEditName" runat="server" Text="Name:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditName" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="lblEditEmailId" runat="server" Text="Email Id:" Font-Bold="true" />
                                <asp:TextBox ID="TextEditEmailId" runat="server" CssClass="form-control" />
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <asp:Label ID="lblEditPhoneNo" runat="server" Text="Phone No:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditPhoneNo" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="lblEditDOB" runat="server" Text="DOB:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditDOB" runat="server" CssClass="form-control" />
                            </div>
                        </div>
                        <div class="row mb-3">
                            <!-- Gender (Left) -->
                            <div class="col-md-6">
                                <div class="d-flex align-items-center">
                                    <asp:Label ID="lblEditGender" runat="server" Text="Gender:" Font-Bold="true" />

                                    <div>
                                        <asp:RadioButtonList ID="RadioEditGender" runat="server" RepeatDirection="Horizontal" CssClass="form-check d-inline-flex">
                                            <asp:ListItem>Male</asp:ListItem>
                                            <asp:ListItem>Female</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>
                                </div>
                            </div>

                            <!-- Address (Right) -->
                            <div class="col-md-6">
                                <asp:Label ID="lblEditAddress" runat="server" Text="Address:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditAddress" runat="server" CssClass="form-control" />
                            </div>
                        </div>


                        <div class="row mb-3">
                            <div class="col-md-6">
                                <asp:Label ID="lblEditState" runat="server" Text="State:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditState" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="lblEditCity" runat="server" Text="City:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditCity" runat="server" CssClass="form-control" />
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <asp:Label ID="lblEditPincode" runat="server" Text="Pincode:" Font-Bold="true" />
                                <asp:TextBox ID="TextEditPincode" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="lblEditCourse" runat="server" Text="Course:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditCourse" runat="server" CssClass="form-control" />
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <asp:Label ID="lblEditFatherName" runat="server" Text="Father Name:" Font-Bold="true" />
                                <asp:TextBox ID="TextEditFatherName" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="lblEditFatherOccupation" runat="server" Text="Father Occupation:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditFatherOccupation" runat="server" CssClass="form-control" />
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <asp:Label ID="lblEditMotherName" runat="server" Text="Mother Name:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditMotherName" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="lblEditMotherOccupation" runat="server" Text="Mother Occupation:" Font-Bold="true" />
                                <asp:TextBox ID="TextEditMotherOccupation" runat="server" CssClass="form-control" />
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <asp:Label ID="lblEditGuardianName" runat="server" Text="Guardian Name:" Font-Bold="true" />
                                <asp:TextBox ID="TextEditGuardianName" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="lblEditGuardianOccupation" runat="server" Text="Guardian Occupation:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditGuardianOccupation" runat="server" CssClass="form-control" />
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <asp:Label ID="lblEditEmergencyPhoneNo" runat="server" Text=" Emergency Phone No :" Font-Bold="true" />

                                <asp:TextBox ID="TextEditEmergencyPhoneNo" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="lblEditSSLCMarks" runat="server" Text=" SSLC Marks:" Font-Bold="true" />

                                <asp:TextBox ID="TextEditSSLCMarks" runat="server" CssClass="form-control" />
                            </div>
                        </div>

                        <!-- SSLC Marks Card Upload -->
                        <div class="row mb-4">
                            <div class="col-md-5">
                                <asp:Label ID="Label49" runat="server" Text="SSLC Marks Card:" Font-Bold="true" />
                                <br />
                                <asp:Label ID="Label50" runat="server" Text="(Max 2MB, .png, .jpg, .jpeg)" ForeColor="Blue" /><br />
                                <asp:Label ID="Label51" runat="server" Text="(Please wait after selecting file)" ForeColor="Blue" />
                            </div>
                            <div class="col-md-7">
                                <asp:FileUpload ID="FileSSLC" runat="server" CssClass="form-control" onchange="ShowImagePreview(this);" />
                                <br />
                                <asp:Image ID="PreviewImage" runat="server" Width="140px" ImageUrl="../ASPX_Images/noimage.jpg" />
                                <br />
                                <asp:Label ID="lblSSLC" runat="server" CssClass="LabelStyles" />
                            </div>
                        </div>

                        <!-- Photo Upload -->
                        <div class="row mb-4">
                            <div class="col-md-5">
                                <asp:Label ID="Label52" runat="server" Text="Upload Photo:" Font-Bold="true" />
                                <br />
                                <asp:Label ID="Label53" runat="server" Text="(Max 2MB, .png, .jpg, .jpeg)" ForeColor="Blue" /><br />
                                <asp:Label ID="Label54" runat="server" Text="(Please wait after selecting file)" ForeColor="Blue" />
                            </div>
                            <div class="col-md-7">
                                <asp:FileUpload ID="FilePhoto" runat="server" CssClass="form-control" onchange="SShowPhotoPreview(this);" />
                                <br />
                                <asp:Image ID="PreviewPhoto" runat="server" Width="140px" ImageUrl="../ASPX_Images/noimage.jpg" />
                                <br />
                                <asp:Label ID="lblPhoto" runat="server" CssClass="LabelStyles" />
                            </div>
                        </div>

                        <!-- ID Card Upload -->
                        <div class="row mb-4">
                            <div class="col-md-5">
                                <asp:Label ID="Label55" runat="server" Text="ID Card:" Font-Bold="true" />
                                <br />
                                <asp:Label ID="Label56" runat="server" Text="(Max 2MB, .png, .jpg, .jpeg)" ForeColor="Blue" /><br />
                                <asp:Label ID="Label57" runat="server" Text="(Please wait after selecting file)" ForeColor="Blue" />
                            </div>
                            <div class="col-md-7">
                                <asp:FileUpload ID="FileID" runat="server" CssClass="form-control" onchange="ShowIDPreview(this);" />
                                <br />
                                <asp:Image ID="PreviewID" runat="server" Width="140px" ImageUrl="../ASPX_Images/noimage.jpg" />
                                <br />
                                <asp:Label ID="lblID" runat="server" CssClass="LabelStyles" />
                            </div>
                        </div>
                        <asp:HiddenField ID="hfEditOnlineApplicationMid" runat="server" />

                        <asp:Button ID="btnSubmitOnlineApplication" runat="server" Text="Update" CssClass="btn btn-success" OnClick="btnSubmitOnlineApplication_Click" />
                        <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancelEdit_Click" />
                    </asp:Panel>




                    <div id="divView" runat="server">

                        <div class="row">
                            <%-- row 1--%>
                            <%-- <div class="col-md-4">
    <asp:Label ID="Label49" runat="server" Text="Name" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
</div>    --%>
                            <div class="col-md-4 row">

                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label111" runat="server" Text="Name" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%-- <div class="col-md-1">
                                <asp:Label ID="Label1" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                                <div class="col-md-7">
                                    <asp:TextBox ID="TextName" runat="server"></asp:TextBox>
                                </div>
                            </div>


                            <div class="col-md-4 row">

                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label2" runat="server" Text="Email Id" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%-- <div class="col-md-1">
                                <asp:Label ID="Label7" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                                <div class="col-md-7">
                                    <asp:TextBox ID="TextEmailId" runat="server"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label9" runat="server" Text="Phone" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%--  <div class="col-md-1">
                                <asp:Label ID="Label12" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                                <div class="col-md-7">
                                    <asp:TextBox ID="TextPhone" runat="server"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <br />

                        <div class="row">
                            <%-- row 2--%>
                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label14" runat="server" Text="DOB" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%-- <div class="col-md-1">
                                <asp:Label ID="Label16" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                                <div class="col-md-7">
                                    <cc1:CalendarExtender ID="CalendarExtender3" runat="server" Format="dd/MM/yyyy" TargetControlID="TextDOB"></cc1:CalendarExtender>
                                    <asp:TextBox ID="TextDOB" runat="server"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label18" runat="server" Text="Gender" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%--<div class="col-md-1">
                                <asp:Label ID="Label20" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                                <div class="col-md-7">
                                    <%--<cc1:CalendarExtender ID="CalendarExtender4" runat="server" Format="dd/MM/yyyy" TargetControlID="TxtDOB"></cc1:CalendarExtender>
                                    <asp:TextBox ID="TextGender" runat="server"></asp:TextBox>  --%>
                                    <asp:RadioButtonList ID="RadioGender" runat="server" Width="50%" RepeatDirection="horizontal">
                                        <asp:ListItem>Male</asp:ListItem>
                                        <asp:ListItem>Female</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>
                            </div>

                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label22" runat="server" Text="Address" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%-- <div class="col-md-1">
                                <asp:Label ID="Label25" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                                <div class="col-md-7">

                                    <asp:TextBox ID="TextAddress" runat="server"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <%-- row 3--%>
                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label3" runat="server" Text="State" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%--  <div class="col-md-1">
                                <asp:Label ID="Label4" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                                <div class="col-md-7">
                                    <asp:DropDownList ID="DropDownState" runat="server" Width="139%" Style="display: inline-block">
                                        <asp:ListItem>-- Select State --</asp:ListItem>
                                        <asp:ListItem>KARNATAKA</asp:ListItem>
                                        <asp:ListItem>KERALA</asp:ListItem>
                                        <asp:ListItem>ANDRA PRADESH</asp:ListItem>
                                        <asp:ListItem>TAMILNADU</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label10" runat="server" Text="City" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%--<div class="col-md-1">
                                <asp:Label ID="Label11" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                                <div class="col-md-7">
                                    <asp:DropDownList ID="CityDropDownList" runat="server" Width="80%" CssClass="form-control"
                                        Style="display: inline-block">
                                        <asp:ListItem>-- Select City --</asp:ListItem>
                                    </asp:DropDownList>

                                </div>
                            </div>


                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label13" runat="server" Text="Pincode" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%-- <div class="col-md-1">
                                <asp:Label ID="Label15" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                                <div class="col-md-7">
                                    <asp:TextBox ID="TextPincode" runat="server"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <br />
                        <div class="row">
                            <%-- row 4--%>
                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label17" runat="server" Text="Course" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>

                                <div class="col-md-7">
                                    <asp:DropDownList ID="DropDownCourse" runat="server" Width="139%" Style="display: inline-block">

                                        <asp:ListItem>-- Select PUC Course --</asp:ListItem>
                                        <asp:ListItem>PCMB </asp:ListItem>
                                        <asp:ListItem>PCMC </asp:ListItem>
                                        <asp:ListItem>CEBA </asp:ListItem>
                                        <asp:ListItem>HEBA </asp:ListItem>
                                        <asp:ListItem>SEBA </asp:ListItem>
                                        <asp:ListItem>MEBA </asp:ListItem>
                                        <asp:ListItem>HEPS </asp:ListItem>
                                    </asp:DropDownList>

                                </div>
                            </div>

                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label33" runat="server" Text="Emergency Phone No" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>

                                <div class="col-md-7">
                                    <asp:TextBox ID="TextEmergencyPhoneNo" runat="server"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label40" runat="server" Text=" SSLC Marks" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>

                                <div class="col-md-7">
                                    <asp:TextBox ID="TextSSLCMarks" runat="server"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <br />

                        <div class="row">
                            <br />

                            <%-- <div class="row">--%>
                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label5" runat="server" Text="From Date " Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%-- <div class="col-md-1">
                                <asp:Label ID="Label36" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>
                                <div class="col-md-7">
                                    <asp:TextBox ID="textFromDate" runat="server" Width=""></asp:TextBox>
                                    <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" TargetControlID="textFromDate"></cc1:CalendarExtender>
                                </div>
                            </div>

                            <br />
                            <br />
                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label8" runat="server" Text="To Date " Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%--<div class="col-md-1">
                                <asp:Label ID="Label42" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>
                                <div class="col-md-7">
                                    <asp:TextBox ID="textToDate" runat="server"></asp:TextBox>
                                    <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" TargetControlID="textToDate"></cc1:CalendarExtender>

                                </div>
                            </div>
                            <asp:Label ID="lblmid" runat="server" Text="" Style="font-size: 15px;" Visible="false" Font-Bold="true"></asp:Label>

                            <div class="col-md-4 row">
                                <div class="col-md-4 text-end">
                                    <asp:Label ID="Label23" runat="server" Text="Show " Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                                </div>
                                <%--<div class="col-md-1">
                                <asp:Label ID="Label24" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>
                                <div class="col-md-7">
                                    <asp:DropDownList ID="ddlShowTop" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlShowTop_SelectedIndexChanged" Width="139%" Style="display: inline-block">
                                        <asp:ListItem>ALL</asp:ListItem>
                                        <asp:ListItem Selected="True">5</asp:ListItem>
                                        <asp:ListItem>10</asp:ListItem>
                                        <asp:ListItem>20</asp:ListItem>
                                        <asp:ListItem>30</asp:ListItem>
                                    </asp:DropDownList>

                                </div>
                            </div>
                        </div>
                        <br />

                        <div class="row">
                            <div class="col-md-6" style="text-align: right">
                            </div>
                            <div class="col-md-6" style="text-align: right">
                                <asp:Button ID="btnsrch" runat="server" Text="Search" OnClick="btnsrch_Click" Style="background-color: #3d1047; color: white; padding: 5px 15px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 100px;" />&nbsp;                        
                         <asp:Button ID="btnreset" runat="server" Text="Reset" OnClick="btnreset_Click" Style="background-color: #3d1047; color: white; padding: 5px 15px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 100px;" />&nbsp; 
                         <asp:Button ID="btnexcel" runat="server" Text="ToExcel" OnClick="btnexcel_Click" Style="background-color: #3d1047; color: white; padding: 5px 15px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 100px;" />
                                <br />
                                <br />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-9" align="left">
                            </div>
                            <div class="col-md-3" align="center">
                                <asp:Label ID="lblCount" runat="server" Font-Bold="true" Text="0 Records Found"></asp:Label>
                            </div>
                        </div>
                        <br />




                        <div class="row">
                            <%-- style="overflow-x: scroll;"--%>
                            <div class="col-md-12" align="center" id="DivExport" style="overflow-x: scroll" runat="server">
                                <br />
                                <asp:Label ID="lblExportHead" Font-Bold="true" runat="server" Text="Application" Font-Size="X-Large" Visible="false"></asp:Label>
                                <asp:Label ID="lblExport" Font-Bold="true" runat="server" Text="Application" Font-Size="X-Large" Visible="false" Style="text-align: left"></asp:Label>


                            <div class="text-center" style="margin-top: 20px;">
    <asp:GridView ID="gvapplication" runat="server" AutoGenerateColumns="false"
        CssClass="Admingridtable1 table table-bordered table-striped"
        Width="85%" EmptyDataText="No Records Found" EnableModelValidation="true"
        OnRowCommand="gvapplication_RowCommand"
        OnRowDataBound="gvapplication_RowDataBound">
                                    <Columns>
                                        <asp:TemplateField HeaderText="Sl no." HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="slno" runat="server" Text='<%# Container.DataItemIndex + 1 %>' ForeColor="#000000" Font-Size="11pt"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Edit" Visible="true">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkEdit" runat="server" Enabled="true" CommandArgument='<%# Eval("application_mid") %>'
                                                    CommandName="lnkEdit" OnClientClick="return confirm('Are you sure want to Edit?')">
                                                          <i class="fa fa-edit"  style="color:Black;font-size:1.5em;"></i>
                                                </asp:LinkButton>

                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Application No" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="ApplicationNo" runat="server" Text='<%#Eval("application_number") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                        <asp:TemplateField HeaderText="Name" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="Name" runat="server" Text='<%#Eval("application_name") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Email Id" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="EmailId" runat="server" Text='<%#Eval("application_email") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Phone No" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="PhoneNo" runat="server" Text='<%#Eval("application_phone") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="DOB" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="date" runat="server" Text='<%#Eval("dob") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Gender" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="Gender" runat="server" Text='<%#Eval("application_gender") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Address" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="Address" runat="server" Text='<%#Eval("application_address") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                        <asp:TemplateField HeaderText="State" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="State" runat="server" Text='<%#Eval("application_state") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="City" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="City" runat="server" Text='<%#Eval("application_city") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Pincode" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="Pincode" runat="server" Text='<%#Eval("application_pincode") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                        <asp:TemplateField HeaderText="Course" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="Course" runat="server" Text='<%#Eval("application_course") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                        <asp:TemplateField HeaderText="Emergency Phone No" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="EmergencyPhoneNo" runat="server" Text='<%#Eval("application_emergency_number") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="SSLC Marks" HeaderStyle-Font-Size="12pt">
                                            <ItemTemplate>
                                                <asp:Label ID="SSLCMarks" runat="server" Text='<%#Eval("application_sslc_marks") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <%-- <asp:TemplateField HeaderText="Apply Date" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="ApplyDate" runat="server" Text='<%#Eval("") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>

                                        <%--                                    <asp:TemplateField HeaderText="SSLC Marks Card " HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <a href='<%#Eval("application_sslc_markscard").ToString().Replace("~","..") %>' target="_blank" id="imglnksslc" runat="server">
                                                <asp:Image ID="lblsslc" runat="server" ImageUrl='<%#Eval("application_sslc_markscard") %>' onchange="ShowImagePreview(this);" Width="100px" Height="100px" /></a>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Upload Photo" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <a href='<%#Eval("application_photo").ToString().Replace("~","..") %>' target="_blank" id="imglnkphoto" runat="server">
                                                <asp:Image ID="lblphoto" runat="server" ImageUrl='<%#Eval("application_photo") %>' onchange="ShowImagePreview(this);" Width="100px" Height="100px" /></a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Id Card" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <a href='<%#Eval("application_idcard").ToString().Replace("~","..") %>' target="_blank" id="imglnkidcard" runat="server">
                                                <asp:Image ID="lblidcard" runat="server" ImageUrl='<%#Eval("application_idcard") %>' onchange="ShowImagePreview(this);" Width="100px" Height="100px" /></a>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>


                                        <%-- <asp:TemplateField HeaderText="View" Visible="true">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkView" runat="server" Enabled="true" CommandArgument='<%# Eval("application_mid") %>'
                                                CommandName="Edt" OnClientClick="return confirm('Are you sure want to Edit?')">
                                                          <i class="fa fa-edit"  style="color:Black;font-size:1.5em;"></i>
                                       
                                            </asp:LinkButton>

                                        </ItemTemplate>
                                    </asp:TemplateField>--%>


                                        <asp:TemplateField HeaderText="Delete" Visible="true">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="Del" runat="server" CommandArgument='<%# Eval("application_mid") %>'
                                                    CommandName="Del" OnClientClick="return confirm('Are you sure want to Delete?')"> <i class="fa fa-trash" style="color:Red;font-size:1.5em;"></i></asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                    </Columns>
                                </asp:GridView>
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
</asp:Content>
