<%@ Page Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.master" AutoEventWireup="true" CodeFile="AdminHome.aspx.cs" Inherits="WebPages_AdminHome" %> 


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>


<%--<%@ Register Assembly="System.Web.DataVisualization" Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>--%>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

 



       <div class="container mt-4">
    <div class="row text-center">

        <!-- Total Applications -->
        <div class="col-md-4 mb-3">
            <div class="card text-white h-80 p-4 shadow rounded-4" style="background: linear-gradient(135deg, #f7971e, #ffd200);">
                <div class="d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Total Applications</h5>
                    <i class="bi bi-bar-chart-line" style="font-size: 1.5rem;"></i>
                </div>
                <h2 class="my-3 font-weight-bold text-white">
                    <asp:Label ID="LabelTotalApplications" runat="server" />
                </h2>
                <%--<span class="text-white-50">Updated recently</span>--%>
            </div>
        </div>
        </br >
        <!-- Today's Applications -->
        <div class="col-md-4 mb-3">
            <div class="card text-white h-80 p-4 shadow rounded-4" style="background: linear-gradient(135deg, #56ccf2, #2f80ed);">
                <div class="d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Today's Applications</h5>
                    <i class="bi bi-bookmark-fill" style="font-size: 1.5rem;"></i>
                </div>
                <h2 class="my-3 font-weight-bold text-white">
                    <asp:Label ID="LabelTodayApplications" runat="server" />
                </h2>
                <%--<span class="text-white-50">Compared to yesterday</span>--%>
            </div>

        </div>
         <div class="col-md-3">
            <div class="card text-white h-100 p-4 shadow rounded-4" style="background: linear-gradient(135deg, #00c9a7, #92fe9d);">
                <div class="d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Gender Wise</h5>
                    <i class="bi bi-gem" style="font-size: 1.5rem;"></i>
                </div>
                <table class="table table-bordered text-center bg-white rounded">
                    <thead class="thead-light">
                        <tr>
                            <th>Gender</th>
                            <th>Total</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td class="text-primary font-weight-bold">Male</td>
                            <td>
                                <asp:Label ID="LabelMale" runat="server" Font-Bold="true" />
                            </td>
                        </tr>
                        <tr>
                            <td class="text-danger font-weight-bold">Female</td>
                            <td>
                                <asp:Label ID="LabelFemale" runat="server" Font-Bold="true" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        
        </br>
        </br >
        <div class="col-md-4 mb-3">
            <div class="card text-white h-80 p-4 shadow rounded-4" style="background: linear-gradient(135deg, #f7971e, #ffd200);">
                <div class="d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Total Payments</h5>
                    <i class="bi bi-bookmark-fill" style="font-size: 1.5rem;"></i>
                </div>
                <h2 class="my-3 font-weight-bold text-white">
                    <asp:Label ID="LabelTotalPayments" runat="server" />
                </h2>
                <%--<span class="text-white-50">Compared to yesterday</span>--%>
            </div>
        </div>
        <br />
        </br >
        <div class="col-md-4">
            <div class="card text-white h-80 p-4 shadow rounded-4" style="background: linear-gradient(135deg, #56ccf2, #2f80ed);">
                <div class="d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Today Payments</h5>
                    <i class="bi bi-bookmark-fill" style="font-size: 1.5rem;"></i>
                </div>
                <h2 class="my-3 font-weight-bold text-white">
                    <asp:Label ID="LabelTodayPayments" runat="server" />
                </h2>
                <%--<span class="text-white-50">Compared to yesterday</span>--%>
            </div>
        </div>
        <br />
        <!-- Gender Wise -->
       

      

    </div>
</div>

         
</asp:Content>

              


<%--<asp:Content ID="Content8" ContentPlaceHolderID="Footer" runat="Server" ></asp:Content>--%>








 






