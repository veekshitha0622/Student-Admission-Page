<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/PublicMasterPage.master" AutoEventWireup="true" CodeFile="PublicHome.aspx.cs" Inherits="WebPages_PublicHome" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Body" runat="server">
    <style>
        .hero {
            position: relative;
            background: url('https://t4.ftcdn.net/jpg/03/23/90/01/360_F_323900197_YRq2Lfh3LMToFyy6X2Ay6jZEN1F7Eczd.jpg') center center / cover no-repeat;
            color: white;
            text-align: center;
            padding: 140px 20px;
        }

        .hero::before {
            content: "";
            position: absolute;
            top: 0; left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5); 
            z-index: 0;
        }

        .hero .hero-content {
            position: relative;
            z-index: 1;
        }

        .main-btn {
            margin-top: 50px; 
            padding: 12px 30px;
            font-size: 18px;
            border-radius: 8px;
            font-weight: bold;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        .about-section {
            padding: 60px 20px;
        }

        footer {
            font-size: 14px;
        }
    </style>

    <!-- Banner / Hero Section -->
    <div class="hero">
        <div class="hero-content">
            <h1 class="display-4 font-weight-bold">Welcome To Online Admission Portal</h1>
            <p class="lead">Submit your application online, track payments and more.</p>
            <asp:Button ID="btnApply" runat="server" Text="Apply Online"
               CssClass="btn btn-warning main-btn"
                PostBackUrl="~/WebPages/OnlineApplicationForm.aspx" />
        </div>
    </div>

    <!-- About Section -->
    <div class="container about-section text-center">
        <h3 class="font-weight-bold mb-3">About Our Institution</h3>
        <p class="lead">
            Our institution is committed to providing high-quality education that empowers students for a brighter future.
This platform enables you to submit your application easily from the comfort of your home.
Explore our courses, complete the application form, and take the first step toward your academic goals.
We value your time and aim to make the admission process smooth and hassle-free.
Join us and become part of a vibrant, knowledge-driven community.
        </p>
    </div>

    <!-- Footer -->
   <%-- <footer class="text-center bg-light p-3">
        &copy; <%= DateTime.Now.Year %> Campus-Connect. All Rights Reserved.
    </footer>--%>
</asp:Content>
