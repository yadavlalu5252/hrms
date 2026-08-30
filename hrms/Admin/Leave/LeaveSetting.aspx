<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="LeaveSetting.aspx.cs" Inherits="HRMS.Admin.Leave.LeaveSetting" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-check-input + label {
            display: none !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Leave Settings</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="index.html"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">Employee
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">Manage Leave Settings</li>
                </ol>
            </nav>
        </div>

    </div>
    <!-- /Breadcrumb -->

    <!-- Leaves Info -->
    <div class="row">

        <asp:Repeater ID="repeater_leave_settings" runat="server">

            <ItemTemplate>

                <div class="col-xl-4 col-md-6">
                    <div class="card">
                        <div class="card-body d-flex align-items-center justify-content-between">

                            <div class="d-flex align-items-center">

                                <div class="form-check form-check-md form-switch me-1">

                                    <asp:HiddenField ID="hidden_leave_type_id"
                                        runat="server"
                                        Value='<%# Eval("LeaveTypeId") %>' />

                                    <asp:CheckBox ID="checkbox_status"
                                        runat="server"
                                        CssClass="form-check-input"
                                        AutoPostBack="true"
                                        OnCheckedChanged="checkbox_status_CheckedChanged"
                                        Checked='<%# Eval("Status").ToString() == "Active" %>' />

                                </div>

                                <h6 class="d-flex align-items-center">
                                    <%# Eval("LeaveType") %>
                                </h6>

                            </div>

                            <div class="d-flex align-items-center">

                                <a href="javascript:void(0);"
                                    class="text-decoration-underline me-2">Custom Policy
                                </a>

                                <a href="javascript:void(0);">
                                    <i class="ti ti-settings"></i>
                                </a>

                            </div>

                        </div>
                    </div>
                </div>

            </ItemTemplate>

        </asp:Repeater>

    </div>



    <!-- /Leaves Info -->


    <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
        <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
        <p>Designed &amp; Developed By <a href="javascript:void(0);" class="text-primary">Dreams</a></p>
    </div>

</asp:Content>
