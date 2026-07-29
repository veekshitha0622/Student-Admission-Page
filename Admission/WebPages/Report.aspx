<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.master" AutoEventWireup="true" CodeFile="Report.aspx.cs" Inherits="WebPages_Report" %>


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


    <%--<div class="container">--%>
        <br />
     
        <div class="row">
            <%--<div class="col-md-1"></div>--%>
            <div class="col-md-12" style="text-align: center">
                <div style="border: 4px solid #030203; border-width: initial; border-radius: 12px; padding: 20px; background-color: white; margin-top: 0.5%; box-shadow: 3px 6px 11px 5px #5f2069">
                    <br />
                    <div class="row">
                        <div class="col-md-4"></div>
                        <div class="col-md-4">
                            <h2>Report</h2>
                            <br />
                            <asp:Label ID="Label6" runat="server" Font-Bold="true" CssClass="LabelStyleValidation"></asp:Label>
                        </div>
                        <div class="col-md-4"></div>
                    </div>

                 <asp:Panel ID="panelEdit" runat="server" Visible="false" CssClass="container mt-4">
                       <h4>Edit Report</h4>
                          <div class="row mb-3">
        <div class="col-md-6">
            <asp:Label ID="lblEditAppNo" runat="server" Text="Application Number:" Font-Bold="true" />
            <asp:Label ID="lblEditAppNoValue" runat="server" Font-Bold="true" CssClass="ms-2" />
        </div>
                               <div class="col-md-6">
                       <asp:Label ID="lblEditCourse" runat="server" Text="Course:" Font-Bold="true" />

            <asp:TextBox ID="TextEditCourse" runat="server" CssClass="form-control" />
        </div>
    </div>
   


                     <%-- <asp:Label ID="lblEditName" runat="server" Text="Name:" Font-Bold="true" />
                       <asp:TextBox ID="TextEditName" runat="server" Font-Bold="true" /><br /><br />--%>

                 <%--     <asp:Label ID="lblEditCourse" runat="server" Text="Course:" Font-Bold="true" />
                       <asp:TextBox ID="TextEditCourse" runat="server" Width="150px" /><br /><br />--%>
                      <div class="row mb-3">
        <div class="col-md-6">
            <asp:Label ID="lblEditAmount" runat="server" Text="Amount:" Font-Bold="true" />
            <asp:TextBox ID="TextEditAmount" runat="server" CssClass="form-control" />
        </div>
        <div class="col-md-6">
        <asp:Label ID="lblEditTransactionNo" runat="server" Text="Transaction No:" Font-Bold="true" />
        <asp:TextBox ID="TextEditTransactionNo" runat="server" CssClass="form-control" />
    </div>
    </div>
                       <div class="row mb-3">
    <!-- Mode of Payment -->
    <div class="col-md-6">
        <asp:Label ID="lblEditMode" runat="server" Text="Mode of Payment:" Font-Bold="true" />
        <asp:RadioButtonList ID="RadioEditMode" runat="server" RepeatDirection="Vertical" CssClass="form-check">
            <asp:ListItem>NEFT</asp:ListItem>
            <asp:ListItem>UPI</asp:ListItem>
            <asp:ListItem>CHEQUE</asp:ListItem>
        </asp:RadioButtonList>
    </div>

</div>    
                         <asp:HiddenField ID="hfEditPaymentMid" runat="server" />
                         <asp:HiddenField ID="hfEditOnlineApplicationMid" runat="server" />
                        <asp:HiddenField ID="hfEditReport" runat="server" />
                      
                    <asp:Button ID="btnSubmitReport" runat="server" Text="Update" CssClass="btn btn-success" OnClick="btnSubmitReport_Click" />
                     <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancelEdit_Click" />

                       
    </asp:Panel>


                    <div id ="divView" runat="server">
                    <div class="row">
                        <%-- row 1--%>

                         <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label7" runat="server" Text="Application No" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                           
                            <div class="col-md-7">
                                <asp:TextBox ID="TextApplicationNo" runat="server"></asp:TextBox>
                            </div>
                        </div>

                        <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label111" runat="server" Text="Name" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                         

                            <div class="col-md-7">
                                <asp:TextBox ID="TextName" runat="server"></asp:TextBox>
                            </div>
                        </div>
                         <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label23" runat="server" Text="Course" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                          <%--  <div class="col-md-1">
                                <asp:Label ID="Label24" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                            <div class="col-md-7">
                                <asp:DropDownList ID="DropDownCourse" runat="server" Width="139%" Style="display: inline-block">

                                    <asp:ListItem>-- Select PUC Course --</asp:ListItem>
                                    <asp:ListItem>PCMB </asp:ListItem>
                                    <asp:ListItem>PCMC</asp:ListItem>
                                    <asp:ListItem>CEBA </asp:ListItem>
                                    <asp:ListItem>HEBA </asp:ListItem>
                                    <asp:ListItem>SEBA </asp:ListItem>
                                    <asp:ListItem>MEBA </asp:ListItem>
                                    <asp:ListItem>HEPS </asp:ListItem>
                                </asp:DropDownList>

                                <%--<asp:TextBox ID="TextState" runat="server"></asp:TextBox>     --%>
                            </div>
                        </div>


                    </div>

                    <br />

                    <div class="row">
                        <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label51" runat="server" Text="Amount" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                            <%--<div class="col-md-1">
                                <asp:Label ID="Label52" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                            <div class="col-md-7">
                                <asp:TextBox ID="TextAmount" runat="server"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label53" runat="server" Text="Mode of Payment" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                           <%-- <div class="col-md-1">
                                <asp:Label ID="Label54" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                            <div class="col-md-7">
                                <%--<cc1:CalendarExtender ID="CalendarExtender4" runat="server" Format="dd/MM/yyyy" TargetControlID="TxtDOB"></cc1:CalendarExtender>
                                    <asp:TextBox ID="TextGender" runat="server"></asp:TextBox>  --%>
                                <asp:RadioButtonList ID="RadioButtonMode" runat="server" Width="50%" RepeatDirection="horizontal"  RepeatLayout="Flow"
        CssClass="d-flex gap-4 pt-1">
                                   <asp:ListItem>NEFT</asp:ListItem>
                                    <asp:ListItem>  UPI </asp:ListItem>
                                    <asp:ListItem>CHEQUE</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>


                         <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label49" runat="server" Text="Transaction No" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                           <%-- <div class="col-md-1">
                                <asp:Label ID="Label50" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                            <div class="col-md-7">
                                <asp:TextBox ID="TextransactionNo" runat="server"></asp:TextBox>
                            </div>
                        </div>

                    </div>
                    <br />

                    <div class="row">
                       
                         <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label5" runat="server" Text="From Date " Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                            <%--<div class="col-md-1">
                                <asp:Label ID="Label36" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>
                            <div class="col-md-7">
                                <asp:TextBox ID="textfromdate" runat="server" Width=""></asp:TextBox>
                                <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" TargetControlID="textfromdate"></cc1:CalendarExtender>
                            </div>
                        </div>


                         <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label8" runat="server" Text="To Date " Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                           <%-- <div class="col-md-1">
                                <asp:Label ID="Label42" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>
                            <div class="col-md-7">
                                <asp:TextBox ID="texttodate" runat="server"></asp:TextBox>
                                <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" TargetControlID="texttodate"></cc1:CalendarExtender>

                            </div>
                        </div>
                        <asp:Label ID="lblmid" runat="server" Text="" Style="font-size: 15px;" Visible="false" Font-Bold="true"></asp:Label>
                         <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label2" runat="server" Text="Show " Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                            <%--<div class="col-md-1">
                                <asp:Label ID="Label3" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>
                            <div class="col-md-7">
                                <asp:DropDownList ID="ddlShowTop" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlShowTop_SelectedIndexChanged" Width="120%" Style="display: inline-block">
                                    <asp:ListItem>ALL</asp:ListItem>
                                    <asp:ListItem Selected="True">5</asp:ListItem>
                                     <asp:ListItem>10</asp:ListItem>
                                    <asp:ListItem>20</asp:ListItem>
                                </asp:DropDownList>

                            </div>
                        </div>

                    </div>
                    <br />

                    <div class="row">
                        <div class="col-md-5 aligntext">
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

                          <div class="col-md-12" align="center" id="DivExport" style="overflow-x: scroll" runat="server">
                    
                        <%-- style="overflow-x: scroll;"--%>
                      <div class="row">
                            <br />
                            <asp:Label ID="lblExportHead" Font-Bold="true" runat="server" Text="Report" Font-Size="X-Large" Visible="false"></asp:Label>
                            <asp:Label ID="lblExport" Font-Bold="true" runat="server" Text="Report" Font-Size="X-Large" Visible="false" Style="text-align: left"></asp:Label>

                             <div class="text-center" style="margin-top: 20px;">
    <asp:GridView ID="gvfiles" runat="server" AutoGenerateColumns="false"
        CssClass="Admingridtable1 table table-bordered table-striped"
        Width="85%" EmptyDataText="No Records Found" EnableModelValidation="true"
        OnRowCommand="gvfiles_RowCommand"
        OnRowDataBound="gvfiles_RowDataBound">
                                <Columns>
                                    <asp:TemplateField HeaderText="Sl no." HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="slno" runat="server" Text='<%# Container.DataItemIndex + 1 %>' ForeColor="#000000" Font-Size="11pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                      <asp:TemplateField HeaderText="Edit" Visible="true">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkEdit" runat="server" Enabled="true" CommandArgument='<%# Eval("application_mid") %>'
                                                CommandName="EditR" OnClientClick="return confirm('Are you sure want to Edit?')">
                                                          <i class="fa fa-edit"  style="color:Black;font-size:1.5em;"></i>
                                       
                                            </asp:LinkButton>

                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Application No" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="ApplicationNo" runat="server" Text='<%#Eval("application_number") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>


                                    <asp:TemplateField HeaderText="Course" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="Course" runat="server" Text='<%#Eval("application_course") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>


                                  <%--  <asp:TemplateField HeaderText="Apply Date" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="ApplyDate" runat="server" Text='<%#Eval("") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>


                                    <asp:TemplateField HeaderText="Amount" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="Amount" runat="server" Text='<%#Eval("payment_amount") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                     <asp:TemplateField HeaderText="Mode of Payment" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="ModeofPayment" runat="server" Text='<%#Eval("payment_mode") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Transaction Number" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="TransactionNo" runat="server" Text='<%#Eval("payment_transaction_id") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                   
                                    <%-- <asp:TemplateField HeaderText="Payment Date" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="date" runat="server" Text='<%#Eval("payment_application_mid") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>

                                    <asp:TemplateField HeaderText="Delete" Visible="true">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkDel" runat="server" CommandArgument='<%# Eval("application_mid") %>'
                                                CommandName="Del" OnClientClick="return confirm('Are you sure want to Delete?')"> <i class="fa fa-trash" style="color:Red;font-size:1.5em;"></i></asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>


                                    <%--<asp:TemplateField HeaderText="View" Visible="true">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkView" runat="server" Enabled="true" CommandArgument='<%# Eval("application_mid") %>'
                                                CommandName="Edt" OnClientClick="return confirm('Are you sure want to Edit?')">
                                                          <i class="fa fa-edit"  style="color:Black;font-size:1.5em;"></i>
                                       
                                            </asp:LinkButton>

                                        </ItemTemplate>
                                    </asp:TemplateField>--%>

                                   
                                    <%--<asp:TemplateField HeaderText="Delete" Visible="true">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="Del" runat="server" CommandArgument='<%# Eval("payment_application_mid") %>'
                                                CommandName="Del" OnClientClick="return confirm('Are you sure want to Delete?')"> <i class="fa fa-trash" style="color:Red;font-size:1.5em;"></i></asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>


                                </Columns>
                            </asp:GridView>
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
    <%--</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="Footer" runat="Server">--%>
</asp:Content>


