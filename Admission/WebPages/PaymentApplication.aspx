<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/PublicMasterPage.master" AutoEventWireup="true" CodeFile="PaymentApplication.aspx.cs" Inherits="WebPages_PaymentApplication" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>


<asp:Content ID="Content5" ContentPlaceHolderID="head" runat="Server">

<%--<asp:Content ID="Content6" ContentPlaceHolderID="Header" runat="Server">--%>

 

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

</asp:Content>

 
<asp:Content ID="Content2" ContentPlaceHolderID="Header" Runat="Server"></asp:Content>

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
                            <h2>Payment Application Form</h2>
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
                        <%--application no--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label20" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="LabelAppno" runat="server" Text="Application No :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextApplicationNo" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server"
                                FilterType="Numbers,uppercaseletters,lowercaseletters,custom" ValidChars="-,/ "
                                TargetControlID="TextApplicationNo">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator9" CssClass="rfv" runat="server"
                                ControlToValidate="TextApplicationNo" SetFocusOnError="True" ErrorMessage="Enter Application No" style="font-size:10px;color:red"></asp:RequiredFieldValidator>
                        </div>
                        <asp:Label ID="lblVerifyMessage" runat="server" Visible="false"></asp:Label>

                    </div>
                    <div class="row">
                        <div class="col-md-5 aligntext"></div>
                        <div class="col-md-6 aligntext1">
                            <asp:Button ID="btnVerify" runat="server" Text="Verify" CssClass="btn btn-primary" OnClick="btnverify_Click" Style="background-color: #3d1047; color: white; padding: 10px 32px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 150px;" />
                            <%-- <asp:Button ID="Button4" runat="server" Text="Reset" CssClass="btn btn-primary" OnClick="btnLogin_Click" Style="background-color: #d44939; color: white; padding: 10px 32px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 200px;" />--%>
                            <asp:Label ID="Label7" runat="server" ForeColor="Red" Font-Bold="true" />

                        </div>
                        <div class="col-md-3"></div>

                    </div>

                    <br />

                    <asp:Panel ID="panelPaymentDetails" runat="server" Visible="false">
                
                     <div class="row">
                        <%--Amount--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label2" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label4" runat="server" Text="Amount :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextAmount" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server"
                                FilterType="Numbers,uppercaseletters,lowercaseletters,custom" ValidChars="-,/ "
                                TargetControlID="TextAmount">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" CssClass="rfv" runat="server"
                                ControlToValidate="TextAmount" SetFocusOnError="True" ErrorMessage="Enter amount" style="font-size:10px;color:red"></asp:RequiredFieldValidator>

                        </div>
                    </div>



                    <div class="row">
                        <%-- mod of payment--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label22" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label23" runat="server" Text="Mode of Payment:" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <%--                            <asp:TextBox ID="TextGender" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>--%>
                            <asp:RadioButtonList ID="RadioPayment" runat="server" RepeatDirection="Vertical">
                                <asp:ListItem>NEFT</asp:ListItem>
                                <asp:ListItem>UPI</asp:ListItem>
                                <asp:ListItem>CHEQUE</asp:ListItem>
                            </asp:RadioButtonList>

                            <%--<cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server"
                                FilterType="UppercaseLetters,LowercaseLetters,custom" ValidChars=" "
                                TargetControlID="RadioGender">
                            </cc1:FilteredTextBoxExtender>--%>

         <asp:RequiredFieldValidator ID="RequiredFieldValidator10" CssClass="rfv" runat="server"
             ControlToValidate="RadioPayment" SetFocusOnError="True"
              ErrorMessage="select mode of payment" style="font-size:10px;color:red"></asp:RequiredFieldValidator>

                            <%--<asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TextName"
                                CssClass="LabelStyleRequired" ErrorMessage="Enter Full Name" SetFocusOnError="True"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">
                            </asp:RegularExpressionValidator>--%>

                        </div>
                    </div>

                    <div class="row">
                        <%--Transaction no--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label1" runat="server" Text="*" Style="font-size: 10px; color: red;" Font-Bold="true"></asp:Label>

                            <asp:Label ID="Label3" runat="server" Text="Transaction No :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextTransactionNo" runat="server" Width="80%" CssClass="form-control"></asp:TextBox>

                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server"
                                FilterType="Numbers,uppercaseletters,lowercaseletters,custom" ValidChars="-,/ "
                                TargetControlID="TextTransactionNo">
                            </cc1:FilteredTextBoxExtender>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" CssClass="rfv" runat="server"
                                ControlToValidate="TextTransactionNo" SetFocusOnError="True" ErrorMessage="Enter Transaction No" style="font-size:10px;color:red"></asp:RequiredFieldValidator>

                        </div>
                    </div>

                    <div class="row">
                        <%--Transaction photo--%>
                        <div class="col-md-4 aligntext">
                            <asp:Label ID="Label32" runat="server" Text="Transaction Photo :" Style="font-size: 16px;" ForeColor="#080808" Font-Bold="true"></asp:Label>
                            <br />
                            <br />

                            <asp:Label ID="Label34" runat="server" Text="(Photo Size Max 2MB & Format: .png,.jpg,.jpeg)" ForeColor="Blue"></asp:Label><br />
                            <asp:Label ID="Label36" runat="server" Text="(Once you select file, Please Wait for upload)" ForeColor="blue"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1 ">
                            <asp:FileUpload ID="FileTphoto" onchange=" ShowImagePreview(this);" runat="server"></asp:FileUpload>
                            <%--<a id="A2" runat="server" visible="false" target="_blank"></a>--%>
                            <br />
                            <br />
                            <asp:Image ID="PreviewImage" runat="server" Width="140px" ImageUrl="../ASPX_Images/noimage.jpg" />
                            <%--  <a id="A1" runat="server" visible="false" target="_blank"></a>--%>
                            <br />
                            <asp:Label ID="lblphoto" runat="server" CssClass="LabelStyles" Visible="true"></asp:Label>
                        </div>
                        </div>




                    <%-- <div class="row">
                        <div class="col-md-5 aligntext">

                            <asp:Label ID="Label4" runat="server" Text="*" Style="font-size: 15px; color: red;" Font-Bold="true"></asp:Label>
                            <asp:Label ID="Label2" runat="server" Text="Password :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TxtPassword" runat="server" Width="80%" CssClass="form-control" TextMode="Password"></asp:TextBox>

                            <%-- <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server"
                                FilterType="UpperCaseLetters,LowerCaseLetters,Custom" ValidChars=" ."
                                TargetControlID="TxtPassword">
                            </cc1:FilteredTextBoxExtender>--%>
                    <%-- <asp:RequiredFieldValidator ID="RequiredFieldValidator18" CssClass="rfv" runat="server"
                                ControlToValidate="TxtPassword" SetFocusOnError="True" ErrorMessage="Enter Password"></asp:RequiredFieldValidator>
                        </div>
                    </div>--%>

                    <br/>
                   <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                          <%--  <div class="col-md-1"></div>--%>
                    <div class="col-md-4 aligntext">
              <asp:Label ID="Label10" runat="server" Text="*" CssClass="LabelStyleValidation" Font-Bold="true" ForeColor="Red"></asp:Label>
              <asp:Label ID="Label11" runat="server" Text="Enter the sum of two numbers: " Font-Bold="true"></asp:Label>
                            </div>
                            <div class="col-md-6 aligntext1"> 
                                <asp:Label ID="lblStopSpam" runat="server" Font-Bold="true" Text=" "></asp:Label>
            <asp:TextBox ID="textStopSpam" Style="width: 25%; display: inline" runat="server" CssClass="form-control Textbox"></asp:TextBox>
             <asp:LinkButton ID="Linkbutton1" runat="server" CausesValidation="false" OnClick="Linkbutton1_Click"><i style="font-size:24px" class="fa">&#xf021;</i></asp:LinkButton>
                                <br />
    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter the Answer" ControlToValidate="textStopSpam" CssClass="LabelStyleValidation" InitialValue="" Display="Dynamic" Style="display: inline; color: red"></asp:RequiredFieldValidator>
                            </div>
                          </div>

                    </ContentTemplate>
                </asp:UpdatePanel>
                <br />
                <br />

                    <div class="row">
                        <div class="col-md-4"></div>
                        <div class="col-md-6 aligntext1">
                            <asp:Button ID="Buttonsave" runat="server" Text="Save"  CssClass="btn btn-primary" OnClick="btnsave_Click" Style="background-color: #3d1047; color: white; padding: 10px 32px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 150px;" />

                            <%--<asp:Button ID="Button2" runat="server" Text="Reset" CssClass="btn btn-primary" OnClick="btnLogin_Click" Style="background-color: #d44939; color: white; padding: 10px 32px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 200px;" />--%>
                        </div>
                        <div class="col-md-3"></div>

                    </div>

                     </asp:Panel>   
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




