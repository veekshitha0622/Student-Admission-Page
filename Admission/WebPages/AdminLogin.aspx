<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/PublicMasterPage.master" AutoEventWireup="true" CodeFile="AdminLogin.aspx.cs" Inherits="WebPages_AdminLogin" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Header" runat="Server"></asp:Content>



<asp:Content ID="Content3" ContentPlaceHolderID="Body" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="container">
        <br />
        <br />
        <div class="row">
            <div class="col-md-2"></div>
            <div class="col-md-8" style="text-align: center">
                <div style="border: 4px solid #030203; border-width: initial; border-radius: 10px; padding: 20px; background-color: white; margin-top: 0.5%; box-shadow: 3px 6px 11px 5px #5f2069">
                    <br />
                    <div class="row">

                        <div class="col-md-4"></div>
                        <div class="col-md-4">
                            <h2>Login</h2>
                            <br />
                            <asp:Label ID="Label6" runat="server" Font-Bold="true" CssClass="LabelStyleValidation"
                                Text="(*) Fields Are Mandatory" ForeColor="red" Font-Size="14px"></asp:Label>
                        </div>
                        <div class="col-md-4"></div>

                    </div>
                    <br />
                    <%-- <div class="row">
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
                        <div class="col-md-5 aligntext">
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
                    <br />

                    <div class="row">
                        <div class="col-md-5 aligntext">

                            <asp:Label ID="Label4" runat="server" Text="*" Style="font-size: 15px; color: red;" Font-Bold="true"></asp:Label>
                            <asp:Label ID="Label2" runat="server" Text="Password :" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                        </div>
                        <div class="col-md-6 aligntext1">
                            <asp:TextBox ID="TextPassword" runat="server" Width="80%" CssClass="form-control" TextMode="Password"></asp:TextBox>

                            <%-- <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server"
                                FilterType="UpperCaseLetters,LowerCaseLetters,Custom" ValidChars=" ."
                                TargetControlID="TxtPassword">
                            </cc1:FilteredTextBoxExtender>--%>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator18" CssClass="rfv" runat="server"
                                ControlToValidate="TextPassword" SetFocusOnError="True" ErrorMessage="Enter Password" Style="font-size: 15px; color: red;"></asp:RequiredFieldValidator>
                        </div>
                    </div>


                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                            <div class="row">
                                <%--  <div class="col-md-1"></div>--%>
                                <div class="col-md-5 aligntext">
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
                        <div class="col-md-3"></div>
                        <div class="col-md-6">
                            <asp:Button ID="ButtonLogin" runat="server" Text="Login" CssClass="btn btn-primary" OnClick="btnLogin_Click" Style="background-color: #3d1047; color: white; padding: 10px 32px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 200px;" />
                            <asp:Button ID="ButtonReset" runat="server" Text="Reset" CssClass="btn btn-primary" OnClick="btnReset_Click" Style="background-color: #d44939; color: white; padding: 10px 32px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 200px;" />
                        </div>
                                    <div class="col-md-3"></div>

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
<asp:Content ID="Content4" ContentPlaceHolderID="Footer" runat="Server"></asp:Content>


