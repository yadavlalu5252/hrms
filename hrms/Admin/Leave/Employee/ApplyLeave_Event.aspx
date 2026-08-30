<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/User.Master" AutoEventWireup="true" CodeBehind="ApplyLeave_Event.aspx.cs" Inherits="HRMS.Admin.Leave.Employee.ApplyLeave_Event" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Leaves</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="#"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">Employee</li>
                    <li class="breadcrumb-item active">Apply Leave</li>
                </ol>
            </nav>
        </div>

        <div class="ms-2 head-icons">
            <a href="javascript:void(0);" id="collapse-header">
                <i class="ti ti-chevrons-up"></i>
            </a>
        </div>
    </div>
    <!-- /Breadcrumb -->

    <!-- Leave Balance Cards -->
    <!-- Leaves Info -->


    <!-- Apply Leave Form -->
    <div class="card">
        <div class="card-header">
            <h5>Apply Leave</h5>
        </div>

        <div class="card-body">

            <div class="row">

                <div class="col-md-6">
                    <div class="mb-3">
                        <label class="form-label">Leave Type</label>

                        <asp:DropDownList ID="ddlLeaveType"
                            runat="server"
                            CssClass="form-select">
                            <asp:ListItem>Select Leave Type</asp:ListItem>
                            <asp:ListItem>Paid Leave</asp:ListItem>
                            <asp:ListItem>Sick Leave</asp:ListItem>
                        </asp:DropDownList>

                    </div>
                </div>

                <div class="col-md-6">
                    <div class="mb-3">
                        <label class="form-label">End Date</label>

                        <div class="input-icon-end position-relative">
                            <asp:TextBox ID="txtEndDate"
                                runat="server"
                                CssClass="form-control datetimepicker"
                                TextMode="Date">
                                </asp:TextBox>

                            <span class="input-icon-addon">
                                <i class="ti ti-calendar"></i>
                            </span>
                        </div>

                    </div>
                </div>

                <div class="col-md-6">
                    <div class="mb-3">
                        <label class="form-label">Start Date</label>

                        <div class="input-icon-end position-relative">
                            <asp:TextBox ID="txtStartDate"
                                runat="server"
                                CssClass="form-control datetimepicker"
                                TextMode="Date">
                                </asp:TextBox>

                            <span class="input-icon-addon">
                                <i class="ti ti-calendar"></i>
                            </span>
                        </div>

                    </div>
                </div>

                <div class="col-md-6">
                    <div class="mb-3">
                        <label class="form-label">Reason</label>

                        <asp:TextBox ID="txtReason"
                            runat="server"
                            CssClass="form-control"
                            TextMode="MultiLine"
                            Rows="4">
                            </asp:TextBox>

                    </div>
                </div>

                <div class="col-12 mt-3">

                    <asp:Button ID="btnApply"
                        runat="server"
                        Text="Apply"
                        CssClass="btn btn-primary"
                        OnClick="btnApply_Click" />

                    <asp:HyperLink ID="hlBack"
                        runat="server"
                        NavigateUrl="~/Admin/Leave/Employee/Apply_Leave.aspx"
                        CssClass="btn btn-secondary ms-2">
                            Back to List
                        </asp:HyperLink>

                </div>

            </div>

        </div>
    </div>



    <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
        <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
        <p>Designed &amp; Developed By <a href="#" class="text-primary">Dreams</a></p>
    </div>


</asp:Content>
