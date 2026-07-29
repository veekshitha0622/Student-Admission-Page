<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.master" AutoEventWireup="true" CodeFile="ViewPayment.aspx.cs" Inherits="WebPages_ViewPayment" %>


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
        <br />


        <div class="row">
            <%--<div class="col-md-1"></div>--%>
            <div class="col-md-12" style="text-align: left">
                <div style="border: 4px solid #030203; border-width: initial; border-radius: 12px; padding: 20px; background-color: white; margin-top: 0.5%; box-shadow: 3px 6px 11px 5px #5f2069">
                    <br />
                    <div class="row">
                        <div class="col-md-4"></div>
                        <div class="col-md-4">
                            <h2>View Payment</h2>
                            <br />
                            <asp:Label ID="Label1" runat="server" Font-Bold="true" CssClass="LabelStyleValidation"></asp:Label>
                        </div>
                        <div class="col-md-4"></div>
                    </div>
                 


                    <asp:Panel ID="panelEdit" runat="server" Visible="false" style="margin-top:20px;">
    <h4 class="mb-3">Edit Payment</h4>

    <div class="row mb-3">
        <div class="col-md-6">
            <asp:Label ID="lblEditAppNo" runat="server" Text="Application Number:" Font-Bold="true" />
            <asp:Label ID="lblEditAppNoValue" runat="server" Font-Bold="true" CssClass="ms-2" />
        </div>
    </div>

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

    <div class="row mb-3">
        <div class="col-md-5">
            <asp:Label ID="Label4" runat="server" Text="Transaction Photo :" Style="font-size: 16px;" Font-Bold="true" ForeColor="#080808" /><br /><br />
            <asp:Label ID="Label5" runat="server" Text="(Photo Size Max 2MB & Format: .png,.jpg,.jpeg)" ForeColor="Blue" /><br />
            <asp:Label ID="Label6" runat="server" Text="(Once you select file, Please Wait for upload)" ForeColor="Blue" />
        </div>
        <div class="col-md-7">
            <asp:FileUpload ID="FilePhoto" runat="server" onchange="ShowImagePreview(this);" /><br /><br />
            <asp:Image ID="PreviewImage" runat="server" Width="140px" ImageUrl="../ASPX_Images/noimage.jpg" /><br />
            <asp:Label ID="lblPath" runat="server" Visible="true" CssClass="LabelStyles" />
        </div>
    </div>

    <asp:HiddenField ID="hfEditPaymentMid" runat="server" />

    <div class="row mt-3">
        <div class="col-md-12">
            <asp:Button ID="btnUpdatePayment" runat="server" Text="Update" CssClass="btn btn-success" OnClick="btnUpdatePayment_Click" />
            <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancelEdit_Click" />
        </div>
    </div>
</asp:Panel>

          <div id="divView" runat="server">
                    <div class="row">
                        <%-- row 1--%>
                         <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label111" runat="server" Text="Application No" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                            <%--<div class="col-md-1">
                                <asp:Label ID="Label3" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                            <div class="col-md-7">
                                <asp:TextBox ID="TextApplicationNo" runat="server"></asp:TextBox>
                            </div>
                        </div>

                        <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label11" runat="server" Text="Amount" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                          <%--  <div class="col-md-1">
                                <asp:Label ID="Label12" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                            <div class="col-md-7">
                                <asp:TextBox ID="TextAmount" runat="server"></asp:TextBox>
                            </div>
                        </div>

                        <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label14" runat="server" Text="Transaction No" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                           <%-- <div class="col-md-1">
                                <asp:Label ID="Label15" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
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
                                <asp:Label ID="Label2" runat="server" Text="Mode of Payment" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                           <%-- <div class="col-md-1">
                                <asp:Label ID="Label4" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>

                            <div class="col-md-7">
                                <%--<cc1:CalendarExtender ID="CalendarExtender4" runat="server" Format="dd/MM/yyyy" TargetControlID="TxtDOB"></cc1:CalendarExtender>
                                    <asp:TextBox ID="TextGender" runat="server"></asp:TextBox>  --%>
                                <asp:RadioButtonList ID="Radiomode" runat="server" Width="50%" RepeatDirection="horizontal" RepeatLayout="Flow"
        CssClass="d-flex gap-4 pt-1">
                                    <asp:ListItem>NEFT</asp:ListItem>
                                    <asp:ListItem>UPI</asp:ListItem>
                                    <asp:ListItem>CHEQUE</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>
                       
                    
                        <asp:Label ID="lblmid" runat="server" Text="" Style="font-size: 15px;" Visible="false" Font-Bold="true"></asp:Label>
                  

                         <div class="col-md-4 row">
                            <div class="col-md-4 text-end">
                                <asp:Label ID="Label23" runat="server" Text="Show " Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>
                           <%-- <div class="col-md-1">
                                <asp:Label ID="Label24" runat="server" Text=":" Style="font-size: 15px;" Font-Bold="true"></asp:Label>
                            </div>--%>
                            <div class="col-md-7">
                                <asp:DropDownList ID="ddlShowTop" runat="server" CssClass="form-control"AutoPostBack="true" OnSelectedIndexChanged="ddlShowTop_SelectedIndexChanged" Width="139%" Style="display: inline-block">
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
                        <div class="col-md-5 aligntext">
                            <asp:Button ID="btnsrch" runat="server" Text="Search" OnClick="btnsrch_Click" Style="background-color: #3d1047; color: white; padding: 5px 15px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 100px;" />&nbsp;                        
        <asp:Button ID="btnreset" runat="server" Text="Reset" OnClick="btnreset_Click" Style="background-color: #3d1047; color: white; padding: 5px 15px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 100px;" />&nbsp; 
        <asp:Button ID="btnexcel" runat="server" Text="ToExcel" OnClick="btnexcel_Click" Style="background-color: #3d1047; color: white; padding: 5px 15px; text-align: center; display: inline-block; font-size: 16px; margin: 4px 2px; width: 100px;" />
                            <br />
                            <br />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-9 alignleft">
                        </div>
                        <div class="col-md-3 aligncenter">
                            <asp:Label ID="lblCount" runat="server" Font-Bold="true" Text="0 Records Found"></asp:Label>
                        </div>
                    </div>
                    <br />
              


                    <div class="row">
                        <%-- style="overflow-x: scroll;"--%>
                        <div class="col-md-12  aligncenter" id="DivExport" style="overflow-x: scroll" runat="server">
                            <br />
                            <asp:Label ID="lblExportHead" Font-Bold="true" runat="server" Text="Payment" Font-Size="X-Large" Visible="false"></asp:Label>
                            <asp:Label ID="lblExport" font-Bold="true" runat="server" Text="Payment" Font-Size="X-Large" Visible="false" Style="text-align:left"></asp:Label>
                             <div class="text-center" style="margin-top: 20px;">
    <asp:GridView ID="gvpay" runat="server" AutoGenerateColumns="false"
        CssClass="Admingridtable1 table table-bordered table-striped"
        Width="85%" EmptyDataText="No Records Found" EnableModelValidation="true"
        OnRowCommand="gvpay_RowCommand"
        OnRowDataBound="gvpay_RowDataBound">
                                <Columns>
                                    <asp:TemplateField HeaderText="Sl no." HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="slno" runat="server" Text='<%# Container.DataItemIndex + 1 %>' ForeColor="#000000" Font-Size="11pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Edit" Visible="true">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkEdit" runat="server" Enabled="true" CommandArgument='<%# Eval("payment_mid") %>'
                                                CommandName="EditPay" OnClientClick="return confirm('Are you sure want to Edit?')">
                                                          <i class="fa fa-edit"  style="color:Black;font-size:1.5em;"></i>
                                       
                                            </asp:LinkButton>

                                        </ItemTemplate>
                                    </asp:TemplateField>

                                   <%-- <asp:TemplateField HeaderText="Payment Date" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="date" runat="server" Text='<%#Eval("payment_application_mid") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>

                                    <asp:TemplateField HeaderText="Application Number" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="ApplicationNo" runat="server" Text='<%#Eval("payment_application_number") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>


                                    <asp:TemplateField HeaderText="Amount" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="Amount" runat="server" Text='<%#Eval("payment_amount") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Transaction Number" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="TransactionNo" runat="server" Text='<%#Eval("payment_transaction_id") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Mode of Payment" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <asp:Label ID="ModeofPayment" runat="server" Text='<%#Eval("payment_mode") %>' Font-Size="11pt" ForeColor="#000000"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Transaction Photo" HeaderStyle-Font-Size="12pt">
                                        <ItemTemplate>
                                            <a href='<%#Eval("payment_transaction_photo").ToString().Replace("~","..") %>' target="_blank" id="imglnk" runat="server">
                                                <asp:Image ID="PreviewImage" runat="server" ImageUrl='<%#Eval("payment_transaction_photo ") %>' onchange="ShowImagePreview(this);" Width="100px" Height="100px" /></a>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Delete" Visible="true">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkDel" runat="server" CommandArgument='<%# Eval("payment_mid") %>'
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

    <br />
    <br />
</asp:Content>

