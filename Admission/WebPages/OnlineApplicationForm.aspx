<%@Page Title="OnlineApplicationForm" Language="C#" MasterPageFile="~/MasterPages/PublicMasterPage.master" AutoEventWireup="true" CodeFile="OnlineApplicationForm.aspx.cs" Inherits="WebPages_OnlineApplicationForm" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>


<asp:Content ID="Content5" ContentPlaceHolderID="head" runat="Server">

    <script type="text/javascript">
        function ShowImagePreview(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#<%=PreviewImage.ClientID%>').prop('src', e.target.result)
                        .width(105)
                        .height(105);
                };
                reader.readAsDataURL(input.files[0]); 
                }
            }
    </script>
    <script type="text/javascript">
        function readURL1(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $('#ctl00_ContentPlaceHolder1_PreviewImage').attr('src', e.target.result);
                }

                reader.readAsDataURL(input.files[0]);
            }
        };
    </script>


    <script type="text/javascript">
        function ShowPhotoPreview(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#<%=PreviewPhoto.ClientID%>').prop('src', e.target.result)
                        .width(105)
                        .height(105);
                };
                reader.readAsDataURL(input.files[0]);
                }
            }
    </script>
    <script type="text/javascript">
        function readURL1(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $('#ctl00_ContentPlaceHolder1_PreviewPhoto').attr('src', e.target.result);
                }

                reader.readAsDataURL(input.files[0]);
            }
        };
    </script>

    <script type="text/javascript">
        function ShowIDPreview(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#<%=PreviewID.ClientID%>').prop('src', e.target.result)
                        .width(105)
                        .height(105);
                };
                reader.readAsDataURL(input.files[0]);
                }
            }
    </script>
    <script type="text/javascript">
        function readURL1(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $('#ctl00_ContentPlaceHolder1_PreviewID').attr('src', e.target.result);
                }

                reader.readAsDataURL(input.files[0]);
            }
        };
    </script>

</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="Header" runat="Server">
</asp:Content>


<asp:Content ID="Content7" ContentPlaceHolderID="Body" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="container">

        <br />
        <br />
        <div class="row">
          <div class="col-md-1"></div>
            <div class="col-md-10" style="text-align: center">
                <div style="border: 4px solid #030203; border-width: initial; border-radius: 10px; padding: 20px; background-color: white; margin-top: 0.5%; box-shadow: 3px 6px 11px 5px #5f2069">
                    <br />
                    <div class="row">

                        <%--<div class="col-md-4"></--div>--%>
                        <div class="col-md-12">
                            <h2>Online Application Form</h2>
                            <br />
                            <asp:Label ID="Label6" runat="server" Font-Bold="true" CssClass="LabelStyleValidation"
                                Text="(*) Fields Are Mandatory" ForeColor="red" Font-Size="14px"></asp:Label>
                        </div>
                        <%--<div class="col-md-4"></div>--%>
                    </div>
                    <br />
                    <%--<div class="row">
                            <div class="col-md-3">
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="Label5" runat="server" Font-Bold="true" CssClass="LabelStyleValidation"
                                    Text="(*) Fields Are Mandatory" ForeColor="red" Font-Size="14px"></asp:Label>
                                <br />
                                <br />
                                </div>
                            </div>--%>

                    <br />
                    <div class="row">
                        <%--<% name--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label5" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label7" runat="server" Text="Name :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextName" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" "
                                TargetControlID="TextName">
                            </cc1:FilteredTextBoxExtender>

                              <asp:RequiredFieldValidator ID="RequiredFieldValidator3" CssClass="rfv" runat="server"
                                ControlToValidate="TextName" SetFocusOnError="True" ErrorMessage="Enter Full Name" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                           <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="TextName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>

                    <div class="row">
                        <%--EMAIL--%>

                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label3" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label1" runat="server" Text="Email Id :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextEmailId" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender19" runat="server"
                                FilterType="Numbers,LowercaseLetters,Custom" ValidChars=".@"
                                TargetControlID="TextEmailId">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" CssClass="rfv" runat="server"
                                ControlToValidate="TextEmailId" SetFocusOnError="True" ErrorMessage="Enter Email id" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextEmailId"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Valid Email Id" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>

                        </div>
                    </div>

                    <div class="row">
                        <%--PHONE--%>

                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label20" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label21" runat="server" Text="Phone No :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextPhoneNo" runat="server" MaxLength="10" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server"
                                FilterType="Numbers,custom" ValidChars="+"
                                TargetControlID="TextPhoneNo">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator9" CssClass="rfv" runat="server"
                                ControlToValidate="TextPhoneNo" SetFocusOnError="True" ErrorMessage="Enter Phone No" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>

                    <div class="row">
                        <%--dob--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label8" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label9" runat="server" Text="DOB :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextDOB" runat="server" Width="50%" CssClass="form-control"></asp:TextBox>
                            <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" TargetControlID="TextDOB"></cc1:CalendarExtender>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage=" Enter the Date of Birth" Style="font-size: 15px; color: red;" ControlToValidate="TextDOB"></asp:RequiredFieldValidator>

                        </div>
                    </div>


                    <div class="row">
                        <%-- gender--%>
                         <div class="col-md-4 aligntext">
                            <asp:Label ID="Label22" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label23" runat="server" Text="Gender:" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-7 aligntext1">
                            <%--<asp:TextBox ID="TextGender" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>--%>
                            <asp:RadioButtonList ID="RadioGender" runat="server" RepeatDirection="Vertical" >
                                <asp:ListItem>Male</asp:ListItem>
                                <asp:ListItem>Female</asp:ListItem>
                            </asp:RadioButtonList>

                            <%--<cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" "
                                TargetControlID="RadioGender">
                            </cc1:FilteredTextBoxExtender>--%>

                            <%--                            <asp:RequiredFieldValidator ID="RequiredFieldValidator10" CssClass="rfv" runat="server"
                                ControlToValidate="RadioGender" SetFocusOnError="True" ErrorMessage="select Gender"></asp:RequiredFieldValidator>

                            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>

                    <div class="row">
                        <%--ADDRESS--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label18" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label19" runat="server" Text="Address :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextAddress" TextMode="MultiLine" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" ,-,&"
                                TargetControlID="TextAddress">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" CssClass="rfv" runat="server"
                                ControlToValidate="TextAddress" SetFocusOnError="True" ErrorMessage="Enter adress" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>

                    <div class="row">
                        <%--state--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label12" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label13" runat="server" Text="State :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                           <asp:DropDownList ID="StateDropDownList" runat="server" Width="80%" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="StateDropDownList_SelectedIndexChanged" AppendDataBoundItems="true" Style="display: inline-block">

                                <asp:ListItem>-- Select State --</asp:ListItem>
                                <asp:ListItem>KARNATAKA</asp:ListItem>
                                <asp:ListItem>KERALA</asp:ListItem>
                                <asp:ListItem>ANDRA PRADESH</asp:ListItem>
                                <asp:ListItem>TAMILNADU</asp:ListItem>
                                </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator10" CssClass="rfv" runat="server"
                                ControlToValidate="StateDropDownList" SetFocusOnError="True" ErrorMessage="Select State" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                 
                    <div class="row">
                        <%--city--%>
                         <div class="col-md-4 aligntext">
                            <asp:Label ID="Label14" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label15" runat="server" Text="City :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <%--<asp:DropDownList ID="CityDropDownList" runat="server" Width="80%" CssClass="form-control" Style="display: inline-block">
                                <asp:ListItem>-- Select City --</asp:ListItem>
                                <asp:ListItem>MANGALORE</asp:ListItem>
                                <asp:ListItem>SULYA</asp:ListItem>
                                <asp:ListItem>SURATHKAL</asp:ListItem>
                              </asp:DropDownList>--%>
                            <asp:DropDownList ID="CityDropDownList" runat="server" Width="80%" CssClass="form-control"
    Style="display: inline-block">
    <asp:ListItem>-- Select City --</asp:ListItem>
</asp:DropDownList>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator6" CssClass="rfv" runat="server" ControlToValidate="CityDropDownList" SetFocusOnError="True" ErrorMessage="Select City" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>
                            
                        </div>
                    </div>
                    <br />
                    <div class="row">
                        <%--pincode--%>
                         <div class="col-md-4 aligntext">
                            <asp:Label ID="Label16" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label17" runat="server" Text="Pincode :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextPincode" runat="server" MaxLength="6" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" FilterType="numbers,custom" ValidChars="" TargetControlID="TextPincode">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" CssClass="rfv" runat="server" ControlToValidate="TextPincode" SetFocusOnError="True" ErrorMessage="Enter Pincode" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>

                  
                    <div class="row">
                        <%--course--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label2" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label4" runat="server" Text="Course:" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <%--                            <asp:TextBox ID="TextCourse" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>--%>
                            <asp:DropDownList ID="CourseDropDownList" runat="server" Width="80%" CssClass="form-control" Style="display: inline-block">

                                <asp:ListItem>-- Select PUC Course --</asp:ListItem>
                                <asp:ListItem>PCMB</asp:ListItem>
                                <asp:ListItem>PCMC</asp:ListItem>
                                <asp:ListItem>CEBA</asp:ListItem>
                                <asp:ListItem>HEBA</asp:ListItem>
                                <asp:ListItem>SEBA </asp:ListItem>
                                <asp:ListItem>MEBA </asp:ListItem>
                                <asp:ListItem>HEPS </asp:ListItem>
                                </asp:DropDownList>
                               
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator11" CssClass="rfv" runat="server"
                                ControlToValidate="CourseDropDownList" SetFocusOnError="True" ErrorMessage="Enter Course" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>


                    <div class="row">
                        <%--father name--%>
                         <div class="col-md-4 aligntext">
                            <asp:Label ID="Label24" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label25" runat="server" Text="Father Name:" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextFatherName" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" "
                                TargetControlID="TextFatherName">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator12" CssClass="rfv" runat="server"
                                ControlToValidate="TextFatherName" SetFocusOnError="True" ErrorMessage="Enter Father Name" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>

                    <div class="row">
                        <%--father occupation--%>
                         <div class="col-md-4 aligntext">
                            <asp:Label ID="Label26" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label27" runat="server" Text="Father Occupation:" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextFatherOccupation" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender11" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" "
                                TargetControlID="TextFatherOccupation">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator13" CssClass="rfv" runat="server"
                                ControlToValidate="TextFatherOccupation" SetFocusOnError="True" ErrorMessage="Enter Father Occupation" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>

                    <div class="row">
                        <%--mother name--%>
                         <div class="col-md-4 aligntext">
                            <%--<asp:Label ID="Label28" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>--%>

                            <asp:Label ID="Label29" runat="server" Text="&#160 Mother Name:" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextMotherName" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" "
                                TargetControlID="TextMotherName">
                            </cc1:FilteredTextBoxExtender>

                           <%-- <asp:RequiredFieldValidator ID="RequiredFieldValidator14" CssClass="rfv" runat="server"
                                ControlToValidate="TextMotherName" SetFocusOnError="True" ErrorMessage="Enter Mother Name"></asp:RequiredFieldValidator>--%>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>
                    <br />
                    <div class="row">
                        <%--mother occupation--%>
                         <div class="col-md-4 aligntext">
                            <%--<asp:Label ID="Label30" runat="server" Text=" " Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>--%>

                            <asp:Label ID="Label31" runat="server" Text="&#160 Mother Occupation:" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextMotherOccupation" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" "
                                TargetControlID="TextMotherOccupation">
                            </cc1:FilteredTextBoxExtender>

                            <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator15" CssClass="rfv" runat="server"
                                ControlToValidate="TextMotherOccupation" SetFocusOnError="True" ErrorMessage="Enter the Mother Occupation"></asp:RequiredFieldValidator>--%>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>
                      <br />
                    <div class="row">
                        <%--guardian name--%>
                          <div class="col-md-4 aligntext">
                            <%--                            <asp:Label ID="Label32" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>--%>

                            <asp:Label ID="Label33" runat="server" Text="&#160 Guardian Name:" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextGuardianName" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender14" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" "
                                TargetControlID="TextGuardianName">
                            </cc1:FilteredTextBoxExtender>

                            <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator16" CssClass="rfv" runat="server"
                                ControlToValidate="TextGuardianName" SetFocusOnError="True" ErrorMessage="Enter the Guardian Name"></asp:RequiredFieldValidator>--%>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>
                      <br />
                    <div class="row">
                        <%--guardian occupation--%>
                        <div class="col-md-4 aligntext">
                            <%--<asp:Label ID="Label34" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>--%>

                            <asp:Label ID="Label35" runat="server" Text="&#160 Guardian Occupation:" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextGuardianOccupation" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender15" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" "
                                TargetControlID="TextGuardianOccupation">
                            </cc1:FilteredTextBoxExtender>

                         <%--   <asp:RequiredFieldValidator ID="RequiredFieldValidator17" CssClass="rfv" runat="server"
                                ControlToValidate="TextGuardianOccupation" SetFocusOnError="True" ErrorMessage="Enter the Guardian Occupation"></asp:RequiredFieldValidator>--%>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>
                      <br />
                    <div class="row">
                        <%--EMERGENCY PHONE NO--%>
                       <div class="col-md-4 aligntext">
                            <asp:Label ID="Label28" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label30" runat="server" Text="Emergency Phone No :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextEmergencyPhoneNo" runat="server" MaxLength="10" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server"
                                FilterType="Numbers,custom" ValidChars=""
                                TargetControlID="TextEmergencyPhoneNo">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator22" CssClass="rfv" runat="server"
                                ControlToValidate="TextEmergencyPhoneNo" SetFocusOnError="True" ErrorMessage="Enter Phone No" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>
                      
                    <div class="row">
                        <%--SSLC MARKS--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label41" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label42" runat="server" Text="SSLC Marks :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextSSLCMarks" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server"
                                FilterType="Numbers,custom" ValidChars=".%"
                                TargetControlID="TextSSLCMarks">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" CssClass="rfv" runat="server"
                                ControlToValidate="TextSSLCMarks" SetFocusOnError="True" ErrorMessage="Enter SSLC marks" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>

                            <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TxtName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>
                        </div>
                    </div>

                    <div class="row">
                        <%--SSLC MARKS card--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label40" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>
                            <asp:Label ID="Label32" runat="server" Text="SSLC Marks Card :" Style="font-size: 16px;" ForeColor="#080808" Font-Bold="true"></asp:Label>
                            <br />
                            <br />

                            <asp:Label ID="Label34" runat="server" Text="(Photo Size Max 2MB & Format: .png,.jpg,.jpeg)" ForeColor="Blue"></asp:Label><br />
                            <asp:Label ID="Label36" runat="server" Text="(Once you select file, Please Wait for upload)" ForeColor="blue"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1 ">
                            <asp:FileUpload ID="FileSSLC" onchange="ShowImagePreview(this);" runat="server"></asp:FileUpload>
                            <%--<a id="A2" runat="server" visible="false" target="_blank"></a>--%>
                            <br />
                            <br />
                            <asp:Image ID="PreviewImage" runat="server" Width="140px" ImageUrl="../ASPX_Images/noimage.jpg" />
                            <%--  <a id="A1" runat="server" visible="false" target="_blank"></a>--%>
                            <br />
                            <asp:Label ID="lblSSLC" runat="server" CssClass="LabelStyles" Visible="true"></asp:Label>
                        </div>
                    </div>

                    <br />
                    <div class="row">
                        <%--Applicant Photo--%>
                         <div class="col-md-4 aligntext">
                            <asp:Label ID="Label43" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>
                            <asp:Label ID="Lblfile" runat="server" Text="Upload Photo :" Style="font-size: 16px;" ForeColor="#080808" Font-Bold="true"></asp:Label>
                            <br />
                            <br />

                            <asp:Label ID="lblP" runat="server" Text="(Photo Size Max 2MB & Format: .png,.jpg,.jpeg)" ForeColor="Blue"></asp:Label><br />
                            <asp:Label ID="lblPho" runat="server" Text="(Once you select file, Please Wait for upload)" ForeColor="blue"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1 ">
                            <asp:FileUpload ID="FilePhoto" onchange="ShowPhotoPreview(this);" runat="server"></asp:FileUpload>
                            <%--<a id="A2" runat="server" visible="false" target="_blank"></a>--%>
                            <br />
                            <br />
                            <asp:Image ID="PreviewPhoto" runat="server" Width="140px" ImageUrl="../ASPX_Images/noimage.jpg" />
                            <%--  <a id="A1" runat="server" visible="false" target="_blank"></a>--%>
                            <br />
                            <asp:Label ID="lblPhoto" runat="server" CssClass="LabelStyles" Visible="true"></asp:Label>
                        </div>
                    </div>
                    <br />
                    <div class="row">
                        <%--ID CARD Photo--%>
                          <div class="col-md-4 aligntext">
                            <asp:Label ID="Label44" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>
                            <asp:Label ID="Label37" runat="server" Text="ID Card :" Style="font-size: 16px;" ForeColor="#080808" Font-Bold="true"></asp:Label>
                            <br />
                            <br />

                            <asp:Label ID="Label38" runat="server" Text="(Photo Size Max 2MB & Format: .png,.jpg,.jpeg)" ForeColor="Blue"></asp:Label><br />
                            <asp:Label ID="Label39" runat="server" Text="(Once you select file, Please Wait for upload)" ForeColor="blue"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1 ">
                            <asp:FileUpload ID="FileID" onchange="ShowIDPreview(this);" runat="server"></asp:FileUpload>
                            <%--<a id="A2" runat="server" visible="false" target="_blank"></a>--%>
                            <br />
                            <br />
                            <asp:Image ID="PreviewID" runat="server" Width="140px" ImageUrl="../ASPX_Images/noimage.jpg" />
                            <%--  <a id="A1" runat="server" visible="false" target="_blank"></a>--%>
                            <br />
                            <asp:Label ID="lblID" runat="server" CssClass="LabelStyles" Visible="true"></asp:Label>
                        </div>
                    </div>
                
                    <br />
                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                            <div class="row">
                                <%--  <div class="col-md-1"></div>--%>
                                <div class="col-md-4 aligntext">
                                    <asp:Label ID="Label10" runat="server" Text="*" CssClass="LabelStyleValidation" Font-Bold="true" ForeColor="Red"></asp:Label>
                                    <asp:Label ID="Label11" runat="server" Text="Enter the sum of two numbers: " Font-Bold="true"></asp:Label>
                                </div>
                                <div class="col-md-6 aligntext1">
                                    <asp:Label ID="lblStopSpam" runat="server" Font-Bold="true" Text=""></asp:Label>
                                    <asp:TextBox ID="textStopSpam" Style="width: 70%; display: inline;border: 8px thick black;" runat="server" CssClass="form-control Textbox"></asp:TextBox>
                                    <asp:LinkButton ID="Linkbutton1" runat="server" CausesValidation="false" OnClick="Linkbutton1_Click"><i style="font-size:24px"class="fa"> &#xf021</i></asp:LinkButton>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter the Answer" ControlToValidate="textStopSpam" CssClass="LabelStyleValidation" InitialValue="" Display="Dynamic" Style="display: inline; color: red" ></asp:RequiredFieldValidator>
                                </div>
                            </div>

                        </ContentTemplate>
                    </asp:UpdatePanel>
                    <br />
                    <br />

                    <div class="row">
                        <div class="col-md-3"></div>
                        <div class="col-md-6">
                            <asp:Button ID="Buttonsubmit" runat="server" Text="Submit" CssClass="btn btn-primary" OnClick="btnSubmit_Click" Style="background-color: #3d1047; color: white; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 100px;" />
                            <asp:Button ID="Buttonreset" runat="server" Text="Reset" CausesValidation="false" CssClass="btn btn-primary" OnClick="btnreset_Click" Style="background-color: #3d1047; color: white; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 100px;" />
                        </div>
                        <div class="col-md-3"></div>
                 <div class="col-md-3"></div>      
                 <a href="PaymentApplication.aspx"> If you have submitted your application successfully, click here to continue to payment.</a>
                  </div>  
 
                    
                    </div>
                    <br />
                    <br />
                    <%-- <div class="row">
                        <div class="col-md-5"></div>
                        <div class="col-md-5">
                            <asp:Button ID="Button2" runat="server" Text="Login" CssClass="btn btn-primary" OnClick="btnLogin_Click" Style="background-color: #3d1047; color: white; padding: 10px 32px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 200px;" />
                            &nbsp;&nbsp;
                        </div>
                    </div>--%>
                </div>
            </div>
        </div>
        <br />
        <br />
    </div>

</asp:Content>
<asp:Content ID="Content8" ContentPlaceHolderID="Footer" runat="Server"></asp:Content>



