<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Manager.Master" AutoEventWireup="true" CodeBehind="Leave_Approval.aspx.cs" Inherits="HRMS.Admin.Leave.Manager_Temp.Leave_Approval" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdn.datatables.net/2.3.8/css/dataTables.dataTables.min.css" />
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="https://cdn.datatables.net/2.3.8/js/dataTables.min.js"></script>
<script>
    $(document).ready(function () {
        $('#<%= GridView1.ClientID %>').DataTable();
});
</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <!-- Page Header -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Leave Requests</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="Dashboard.aspx">
                            <i class="ti ti-smart-home"></i>
                        </a>
                    </li>
                    <li class="breadcrumb-item">Manager</li>
                    <li class="breadcrumb-item active" aria-current="page">View Leave Requests
                    </li>
                </ol>
            </nav>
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
                    <i class="ti ti-file-type-pdf me-1"></i>Export as PDF
                            </asp:LinkButton>
                        </li>

                        <li>
                            <asp:LinkButton ID="btnExportExcel"
                                runat="server"
                                CssClass="dropdown-item rounded-1">
                    <i class="ti ti-file-type-xls me-1"></i>Export as Excel
                            </asp:LinkButton>
                        </li>

                    </ul>

                </div>
            </div>
        </div>
    </div>
    <!-- /Page Header -->

    <div class="card">

        <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">

            <h5>Leave List</h5>

            <div class="d-flex align-items-center flex-wrap row-gap-3">

                <div class="me-3">
                    <asp:DropDownList ID="ddlLeaveType"
                        runat="server"
                        CssClass="form-select">
                        <asp:ListItem Text="Paid Leave" />
                        <asp:ListItem Text="Casual Leave" />
                        <asp:ListItem Text="Sick Leave" />
                    </asp:DropDownList>
                </div>

                <div class="me-3">
                    <asp:DropDownList ID="ddlFilter"
                        runat="server"
                        CssClass="form-select">
                        <asp:ListItem Text="Filters" />
                        <asp:ListItem Text="Pending" />
                        <asp:ListItem Text="Approved" />
                        <asp:ListItem Text="Rejected" />
                    </asp:DropDownList>
                </div>

                <div>
                    <asp:DropDownList ID="ddlSort"
                        runat="server"
                        CssClass="form-select">
                        <asp:ListItem Text="Ascending" />
                        <asp:ListItem Text="Descending" />
                    </asp:DropDownList>
                </div>

            </div>

        </div>

        <div class="card-body">

            <div class="table-responsive">

                <div class="table-responsive">
                    <asp:GridView ID="GridView1"
                        runat="server"
                        AutoGenerateColumns="False"
                        CssClass="table table-nowrap table-hover"
                        OnRowCommand="GridView1_RowCommand">

                        <Columns>

                            <asp:TemplateField HeaderText="Leave ID">
                                <ItemTemplate>
                                    <%# Eval("LeaveRequestId") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Leave Type">
                                <ItemTemplate>
                                    <%# Eval("LeaveType") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Employee">
                                <ItemTemplate>
                                    <%# Eval("EmployeeName") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Approved By">
                                <ItemTemplate>
                                    <%# Eval("ApprovedBy") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Start Date">
                                <ItemTemplate>
                                    <%# Convert.ToDateTime(Eval("StartDate")).ToString("dd-MM-yyyy") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="End Date">
                                <ItemTemplate>
                                    <%# Convert.ToDateTime(Eval("EndDate")).ToString("dd-MM-yyyy") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Reason">
                                <ItemTemplate>
                                    <%# Eval("Reason") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="No. Of Days">
                                <ItemTemplate>
                                    <%# Eval("NumberOfDays") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>

                                    <span class='badge <%# Eval("Status").ToString() == "Approved" ? "bg-success" : Eval("Status").ToString() == "Rejected" ? "bg-danger" : "bg-warning" %>'>

                                        <%# Eval("Status") %>

                                    </span>

                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>

                                    <asp:Panel ID="pnlActions"
                                        runat="server"
                                        Visible='<%# Eval("Status").ToString() == "Pending" %>'>

                                        <asp:LinkButton ID="btnApprove"
                                            runat="server"
                                            Text="Approve"
                                            CssClass="btn btn-success btn-sm me-2"
                                            CommandName="ApproveLeave"
                                            CommandArgument='<%# Eval("LeaveRequestId") %>'>
                                        </asp:LinkButton>

                                        <asp:LinkButton ID="btnReject"
                                            runat="server"
                                            Text="Reject"
                                            CssClass="btn btn-danger btn-sm"
                                            CommandName="RejectLeave"
                                            CommandArgument='<%# Eval("LeaveRequestId") %>'>
                                        </asp:LinkButton>

                                    </asp:Panel>

                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>

                    </asp:GridView>
                </div>

            </div>

        </div>

    </div>


    <!-- jQuery -->
    <script src="assets/js/jquery-3.7.1.min.js"></script>

    <!-- Bootstrap Core JS -->
    <script src="assets/js/bootstrap.bundle.min.js"></script>

    <!-- Feather Icon JS -->
    <script src="assets/js/feather.min.js"></script>

    <!-- Slimscroll JS -->
    <script src="assets/js/jquery.slimscroll.min.js"></script>

    <!-- Color Picker JS -->
    <script src="assets/plugins/@simonwep/pickr/pickr.es5.min.js"></script>

    <!-- Datatable JS -->
    <script src="assets/js/jquery.dataTables.min.js"></script>
    <script src="assets/js/dataTables.bootstrap5.min.js"></script>

    <!-- Daterangepikcer JS -->
    <script src="assets/js/moment.js"></script>
    <script src="assets/plugins/daterangepicker/daterangepicker.js"></script>
    <script src="assets/js/bootstrap-datetimepicker.min.js"></script>

    <!-- Select2 JS -->
    <script src="assets/plugins/select2/js/select2.min.js"></script>

    <!-- Chart JS -->
    <script src="assets/plugins/apexchart/apexcharts.min.js"></script>
    <script src="assets/plugins/apexchart/chart-data.js"></script>

    <!-- Custom JS -->
    <script src="assets/js/theme-colorpicker.js"></script>
    <script src="assets/js/script.js"></script>
</asp:Content>
