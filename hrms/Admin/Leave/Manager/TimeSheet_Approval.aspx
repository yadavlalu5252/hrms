<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="TimeSheet_Approval.aspx.cs" Inherits="HRMS.Admin.Leave.Manager_Temp.TimeSheet_Approval" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-wrapper">

    <div class="content">

        <!-- Page Header -->
        <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">

            <div class="my-auto mb-2">
                <h2 class="mb-1">Admin Timesheet Management</h2>
            </div>

            <div class="d-flex my-xl-auto right-content align-items-center flex-wrap">

                <div class="me-2 mb-2">
                    <div class="dropdown">

                        <a href="javascript:void(0);"
                            class="dropdown-toggle btn btn-white d-inline-flex align-items-center"
                            data-bs-toggle="dropdown">

                            <i class="ti ti-file-export me-1"></i>Export
                        </a>

                        <ul class="dropdown-menu dropdown-menu-end p-3">

                            <li>
                                <asp:LinkButton ID="btnExportPDF"
                                    runat="server"
                                    CssClass="dropdown-item rounded-1">
                                    <i class="ti ti-file-type-pdf me-1"></i>
                                    Export as PDF
                                </asp:LinkButton>
                            </li>

                            <li>
                                <asp:LinkButton ID="btnExportExcel"
                                    runat="server"
                                    CssClass="dropdown-item rounded-1">
                                    <i class="ti ti-file-type-xls me-1"></i>
                                    Export as Excel
                                </asp:LinkButton>
                            </li>

                        </ul>

                    </div>
                </div>

            </div>

        </div>
        <!-- /Page Header -->



        <!-- Action Buttons -->

        <div class="mb-3">

            <asp:Button ID="btnApproveSelected"
                runat="server"
                Text="Approve Selected"
                CssClass="btn btn-success me-2" />

            <asp:Button ID="btnRejectSelected"
                runat="server"
                Text="Reject Selected"
                CssClass="btn btn-danger" />

        </div>

        <!-- /Action Buttons -->



        <div class="card">

            <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">

                <h5>Timesheet</h5>

                <div class="d-flex align-items-center flex-wrap row-gap-3">

                    <div class="me-2">

                        <asp:TextBox ID="txtProjectSearch"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Search by Project Name">
                        </asp:TextBox>

                    </div>

                    <div class="me-2">

                        <asp:DropDownList ID="ddlStatus"
                            runat="server"
                            CssClass="form-select">

                            <asp:ListItem Text="All Status" />
                            <asp:ListItem Text="Approved" />
                            <asp:ListItem Text="Rejected" />
                            <asp:ListItem Text="Pending" />

                        </asp:DropDownList>

                    </div>

                    <div>

                        <asp:DropDownList ID="ddlProject"
                            runat="server"
                            CssClass="form-select">

                            <asp:ListItem Text="Projects" />
                            <asp:ListItem Text="Hospital" />
                            <asp:ListItem Text="Restaurant" />
                            <asp:ListItem Text="Estate" />

                        </asp:DropDownList>

                    </div>

                </div>

            </div>



            <div class="card-body">

                <div class="table-responsive">

                    <table class="table table-nowrap datatable">

                        <thead>
                            <tr>
                                <th>
                                    <asp:CheckBox ID="chkAll"
                                        runat="server" />
                                </th>

                                <th>Employee</th>
                                <th>Created At</th>
                                <th>Project</th>
                                <th>Worked Hours</th>
                                <th>Status</th>
                            </tr>
                        </thead>

                        <tbody>

                            <tr>

                                <td>
                                    <asp:CheckBox ID="CheckBox1"
                                        runat="server" />
                                </td>

                                <td>Ram Kheloji</td>
                                <td>28-02-2025</td>
                                <td>Hospital</td>
                                <td>3</td>

                                <td>
                                    <span class="badge bg-success">
                                        Approved
                                    </span>
                                </td>

                            </tr>

                            <tr>

                                <td>
                                    <asp:CheckBox ID="CheckBox2"
                                        runat="server" />
                                </td>

                                <td>Ram Kheloji</td>
                                <td>14-02-2025</td>
                                <td>Restaurant</td>
                                <td>6</td>

                                <td>
                                    <span class="badge bg-danger">
                                        Rejected
                                    </span>
                                </td>

                            </tr>

                            <tr>

                                <td>
                                    <asp:CheckBox ID="CheckBox3"
                                        runat="server" />
                                </td>

                                <td>Nitesh N</td>
                                <td>05-03-2025</td>
                                <td>Estate</td>
                                <td>5</td>

                                <td>
                                    <span class="badge bg-success">
                                        Approved
                                    </span>
                                </td>

                            </tr>

                        </tbody>

                    </table>

                </div>

            </div>

        </div>

    </div>

</div>
</asp:Content>
