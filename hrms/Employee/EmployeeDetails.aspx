<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmployeeDetails.aspx.cs" Inherits="hrms.Employee.EmployeeDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Employee Details</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f7f8fa;
            color: #17233c;
        }

        .container {
            padding: 25px;
        }

        .page-title {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 25px;
        }

        .main-content {
            display: grid;
            grid-template-columns: 325px 1fr;
            gap: 24px;
        }

        /* =========================
           EMPLOYEE CARD
        ========================= */

        .employee-card {
            background: white;
            border: 1px solid #e1e5eb;
            border-radius: 6px;
            overflow: hidden;
        }

        .profile-cover {
            height: 92px;
            background: linear-gradient(135deg, #ff7900, #ff9d00);
            position: relative;
        }

        .profile-image {
            position: absolute;
            width: 82px;
            height: 82px;
            border-radius: 50%;
            background: #eeeeee;
            border: 4px solid white;
            left: 50%;
            bottom: -41px;
            transform: translateX(-50%);
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

            .profile-image img {
                width: 74px;
                height: 74px;
                border-radius: 50%;
                object-fit: cover;
            }

        .employee-name {
            text-align: center;
            margin-top: 50px;
            font-size: 18px;
            font-weight: 600;
        }

        .verified {
            color: #18b56b;
            font-size: 13px;
        }

        .designation {
            width: fit-content;
            margin: 8px auto 20px;
            padding: 5px 12px;
            background: #f0f1f3;
            border-radius: 4px;
            font-size: 12px;
        }

        .employee-info {
            padding: 0 17px 18px;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            font-size: 14px;
        }

        .info-label {
            color: #667085;
        }

        .info-value {
            color: #111827;
            text-align: right;
        }

        .edit-btn {
            width: 100%;
            padding: 12px;
            margin-top: 12px;
            border: none;
            border-radius: 5px;
            background: #121a2b;
            color: white;
            font-size: 14px;
            cursor: pointer;
        }

        .basic-title {
            padding: 18px 17px 10px;
            border-top: 1px solid #e5e7eb;
            font-size: 14px;
            font-weight: 600;
        }

        /* =========================
           RIGHT SIDE
        ========================= */

        .right-side {
            display: flex;
            flex-direction: column;
            gap: 24px;
        }

        .detail-card {
            background: white;
            border: 1px solid #e1e5eb;
            border-radius: 6px;
            overflow: hidden;
        }

        .detail-header {
            height: 68px;
            padding: 0 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid #e5e7eb;
        }

        .detail-title {
            font-size: 16px;
            font-weight: 600;
        }

        .actions {
            display: flex;
            gap: 15px;
            font-size: 16px;
        }

        .detail-body {
            padding: 25px 20px;
            min-height: 70px;
            color: #667085;
            font-size: 14px;
        }

        .empty-body {
            min-height: 65px;
        }

        /* =========================
           BOTTOM TWO CARDS
        ========================= */

        .bottom-cards {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }

        /* =========================
           RESPONSIVE
        ========================= */

        @media(max-width: 900px) {

            .main-content {
                grid-template-columns: 1fr;
            }

            .bottom-cards {
                grid-template-columns: 1fr;
            }
        }
        /* =========================
   EDIT EMPLOYEE MODAL
========================= */

        .edit-modal {
            display: none;
            position: fixed;
            z-index: 9999;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.65);
            align-items: center;
            justify-content: center;
        }

        .edit-modal-content {
            background: white;
            width: 800px;
            max-width: 90%;
            max-height: 90vh;
            overflow-y: auto;
            border-radius: 6px;
        }

        .edit-modal-header {
            padding: 18px;
            border-bottom: 1px solid #e5e7eb;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .edit-modal-title {
            font-size: 20px;
            font-weight: 600;
        }

        .edit-modal-close {
            border: none;
            background: none;
            font-size: 22px;
            cursor: pointer;
        }

        .edit-modal-body {
            padding: 20px;
        }

        .edit-form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .edit-form-group {
            margin-bottom: 15px;
        }

            .edit-form-group label {
                display: block;
                margin-bottom: 6px;
                font-size: 14px;
                font-weight: 500;
            }

        .edit-form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid #d9dee7;
            border-radius: 5px;
            font-size: 14px;
        }

        .edit-form-group-full {
            margin-bottom: 15px;
        }

            .edit-form-group-full label {
                display: block;
                margin-bottom: 6px;
                font-size: 14px;
                font-weight: 500;
            }

        .edit-form-footer {
            padding: 15px 20px;
            border-top: 1px solid #e5e7eb;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }

        .btn-cancel {
            padding: 10px 18px;
            border: 1px solid #d9dee7;
            background: white;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn-update {
            padding: 10px 18px;
            border: none;
            background: #ff6b00;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>

</head>

<body>

    <form id="form1" runat="server">

        <div class="container">

            <div class="page-title">
                Employee Details
            </div>

            <div class="main-content">

                <!-- =========================
                 LEFT EMPLOYEE CARD
            ========================= -->

                <div class="employee-card">

                    <div class="profile-cover">

                        <div class="profile-image">

                            <asp:Image ID="imgProfile"
                                runat="server"
                                Width="74px"
                                Height="74px" />

                        </div>

                    </div>


                    <div class="employee-name">

                        <asp:Label ID="lblName"
                            runat="server">
                        </asp:Label>

                        <span class="verified">●
                        </span>

                    </div>


                    <div class="designation">
                        •
                    <asp:Label ID="lblDesignation"
                        runat="server">
                    </asp:Label>

                    </div>


                    <div class="employee-info">

                        <!-- EMPLOYEE ID -->

                        <div class="info-row">

                            <span class="info-label">▣ Client ID
                            </span>

                            <span class="info-value">

                                <asp:Label ID="lblEmployeeId"
                                    runat="server">
                                </asp:Label>

                            </span>

                        </div>


                        <!-- DEPARTMENT -->

                        <div class="info-row">

                            <span class="info-label">☆ Department
                            </span>

                            <span class="info-value">

                                <asp:Label ID="lblDepartment"
                                    runat="server">
                                </asp:Label>

                            </span>

                        </div>


                        <!-- DATE OF JOINING -->

                        <div class="info-row">

                            <span class="info-label">▣ Date Of Join
                            </span>

                            <span class="info-value">

                                <asp:Label ID="lblJoiningDate"
                                    runat="server">
                                </asp:Label>

                            </span>

                        </div>


                        <!-- REPORTING MANAGER -->

                        <div class="info-row">

                            <span class="info-label">▣ Report Office
                            </span>

                            <span class="info-value">

                                <asp:Label ID="lblManager"
                                    runat="server">
                                </asp:Label>

                            </span>

                        </div>


                        <asp:LinkButton ID="btnEditInfo"
                            runat="server"
                            CssClass="edit-btn"
                            OnClick="btnEditEmployee_Click">

    ✎ Edit Info

</asp:LinkButton>

                    </div>


                    <!-- =========================
                     BASIC INFORMATION
                ========================= -->

                    <div class="basic-title">
                        Basic information

                    </div>


                    <div class="employee-info">


                        <!-- PHONE -->

                        <div class="info-row">

                            <span class="info-label">☎ Phone
                            </span>

                            <span class="info-value">

                                <asp:Label ID="lblPhone"
                                    runat="server">
                                </asp:Label>

                            </span>

                        </div>


                        <!-- EMAIL -->

                        <div class="info-row">

                            <span class="info-label">✉ Email
                            </span>

                            <span class="info-value">

                                <asp:Label ID="lblEmail"
                                    runat="server">
                                </asp:Label>

                            </span>

                        </div>


                        <!-- GENDER -->

                        <div class="info-row">

                            <span class="info-label">⚥ Gender
                            </span>

                            <span class="info-value">

                                <asp:Label ID="lblGender"
                                    runat="server">
                                </asp:Label>

                            </span>

                        </div>


                        <!-- BIRTH DATE -->

                        <div class="info-row">

                            <span class="info-label">▣ Birthday
                            </span>

                            <span class="info-value">

                                <asp:Label ID="lblBirthDate"
                                    runat="server">
                                </asp:Label>

                            </span>

                        </div>


                        <!-- ADDRESS -->

                        <div class="info-row">

                            <span class="info-label">⌖ Address
                            </span>

                            <span class="info-value">

                                <asp:Label ID="lblAddress"
                                    runat="server">
                                </asp:Label>

                            </span>

                        </div>


                    </div>

                </div>


                <!-- =========================
                 RIGHT SIDE
            ========================= -->

                <div class="right-side">


                    <!-- =========================
                     ABOUT EMPLOYEE
                ========================= -->

                    <div class="detail-card">

                        <div class="detail-header">

                            <div class="detail-title">
                                About Employee
                            </div>

                            <div class="actions">

                                <asp:LinkButton ID="btnEditAbout"
                                    runat="server"
                                    OnClick="btnEditEmployee_Click">

        ✎

    </asp:LinkButton>

                                <span>⌃
    </span>

                            </div>

                        </div>


                        <div class="detail-body">

                            <asp:Label ID="lblAboutEmployee"
                                runat="server">
                            </asp:Label>

                        </div>

                    </div>


                    <!-- =========================
                     BANK INFORMATION
                ========================= -->

                    <div class="detail-card">

                        <div class="detail-header">

                            <div class="detail-title">
                                Bank Information
                            </div>

                            <div class="actions">

                                <span>✎
                                </span>

                                <span>＋
                                </span>

                                <span>⌄
                                </span>

                            </div>

                        </div>


                        <div class="detail-body empty-body">
                        </div>

                    </div>


                    <!-- =========================
                     FAMILY INFORMATION
                ========================= -->

                    <div class="detail-card">

                        <div class="detail-header">

                            <div class="detail-title">
                                Family Information
                            </div>

                            <div class="actions">

                                <span>＋
                                </span>

                                <span>✎
                                </span>

                                <span>⌄
                                </span>

                            </div>

                        </div>


                        <div class="detail-body empty-body">
                        </div>

                    </div>


                    <!-- =========================
                     EDUCATION + EXPERIENCE
                ========================= -->

                    <div class="bottom-cards">


                        <!-- EDUCATION -->

                        <div class="detail-card">

                            <div class="detail-header">

                                <div class="detail-title">
                                    Education Details
                                </div>

                                <div class="actions">

                                    <span>＋
                                    </span>

                                    <span>✎
                                    </span>

                                    <span>⌄
                                    </span>

                                </div>

                            </div>


                            <div class="detail-body empty-body">
                            </div>

                        </div>


                        <!-- EXPERIENCE -->

                        <div class="detail-card">

                            <div class="detail-header">

                                <div class="detail-title">
                                    Experience
                                </div>

                                <div class="actions">

                                    <span>＋
                                    </span>

                                    <span>✎
                                    </span>

                                    <span>⌄
                                    </span>

                                </div>

                            </div>


                            <div class="detail-body empty-body">
                            </div>

                        </div>


                    </div>

                </div>

            </div>

        </div>




     <!-- =========================
     EDIT EMPLOYEE MODAL
========================= -->

<div id="edit_employee" class="edit-modal">

    <div class="edit-modal-content">

        <!-- HEADER -->

        <div class="edit-modal-header">

            <div class="edit-modal-title">
                Edit Employee
            </div>

            <button type="button"
                class="edit-modal-close"
                onclick="closeEditModal()">

                ✖

            </button>

        </div>


        <!-- BODY -->

        <div class="edit-modal-body">

            <h4>
                Basic Information
            </h4>


            <div class="edit-form-row">

                <!-- FIRST NAME -->

                <div class="edit-form-group">

                    <label>
                        First Name
                    </label>

                    <asp:TextBox ID="txtEditFirstName"
                        runat="server"
                        CssClass="edit-form-control">
                    </asp:TextBox>

                </div>


                <!-- LAST NAME -->

                <div class="edit-form-group">

                    <label>
                        Last Name
                    </label>

                    <asp:TextBox ID="txtEditLastName"
                        runat="server"
                        CssClass="edit-form-control">
                    </asp:TextBox>

                </div>


                <!-- DATE OF BIRTH -->

                <div class="edit-form-group">

                    <label>
                        Date Of Birth
                    </label>

                    <asp:TextBox ID="txtEditBirthDate"
                        runat="server"
                        CssClass="edit-form-control"
                        TextMode="Date">
                    </asp:TextBox>

                </div>


                <!-- EMAIL -->

                <div class="edit-form-group">

                    <label>
                        Email
                    </label>

                    <asp:TextBox ID="txtEditEmail"
                        runat="server"
                        CssClass="edit-form-control">
                    </asp:TextBox>

                </div>


                <!-- PHONE -->

                <div class="edit-form-group">

                    <label>
                        Phone Number
                    </label>

                    <asp:TextBox ID="txtEditPhone"
                        runat="server"
                        CssClass="edit-form-control">
                    </asp:TextBox>

                </div>


                <!-- ADDRESS -->

                <div class="edit-form-group">

                    <label>
                        Address
                    </label>

                    <asp:TextBox ID="txtEditAddress"
                        runat="server"
                        CssClass="edit-form-control">
                    </asp:TextBox>

                </div>

            </div>


            <!-- ABOUT -->

            <div class="edit-form-group-full">

                <label>
                    About
                </label>

                <asp:TextBox ID="txtEditAbout"
                    runat="server"
                    CssClass="edit-form-control"
                    TextMode="MultiLine"
                    Rows="4">
                </asp:TextBox>

            </div>

        </div>


        <!-- FOOTER -->

        <div class="edit-form-footer">

            <button type="button"
                class="btn-cancel"
                onclick="closeEditModal()">

                Cancel

            </button>


            <asp:Button ID="btnUpdateEmployee"
                runat="server"
                Text="Update"
                CssClass="btn-update"
                OnClick="btnUpdateEmployee_Click" />

        </div>

    </div>

</div>


<script type="text/javascript">

    function showEditModal() {

        document.getElementById("edit_employee").style.display = "flex";

    }


    function closeEditModal() {

        document.getElementById("edit_employee").style.display = "none";

    }

</script>
    </form>

</body>

</html>
