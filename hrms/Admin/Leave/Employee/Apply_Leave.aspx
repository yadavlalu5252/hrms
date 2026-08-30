<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/User.Master" AutoEventWireup="true" CodeBehind="Apply_Leave.aspx.cs" Inherits="HRMS.Admin.Leave.Employee.Apply_Leave" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="https://cdn.datatables.net/2.3.8/js/dataTables.min.js"></script>
<script>
    $(document).ready(function () {
        $('#<%= GridView1.ClientID %>').DataTable();
});
</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


            <!-- Breadcrumb -->
            <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
                <div class="my-auto mb-2">
                    <h2 class="mb-1">Leaves</h2>
                    <nav>
                        <ol class="breadcrumb mb-0">
                            <li class="breadcrumb-item">
                                <a href="index.html"><i class="ti ti-smart-home"></i></a>
                            </li>
                            <li class="breadcrumb-item">Employee
                            </li>
                            <li class="breadcrumb-item active" aria-current="page">Leaves</li>
                        </ol>
                    </nav>
                </div>
                <div class="d-flex my-xl-auto right-content align-items-center flex-wrap ">
                    <div class="me-2 mb-2">
                    </div>
                    <div class="mb-2">
                        <asp:HyperLink ID="hlApplyLeave"
                            runat="server"
                            NavigateUrl="~/Admin/Leave/Employee/ApplyLeave_Event.aspx"
                            CssClass="btn btn-primary d-flex align-items-center">
    <i class="ti ti-circle-plus me-2"></i>Apply Leave
                        </asp:HyperLink>
                    </div>
                    <div class="head-icons ms-2">
                        <a href="javascript:void(0);" class="" data-bs-toggle="tooltip" data-bs-placement="top" data-bs-original-title="Collapse" id="collapse-header">
                            <i class="ti ti-chevrons-up"></i>
                        </a>
                    </div>
                </div>
            </div>
            <!-- /Breadcrumb -->

            <asp:Repeater ID="rptLeaveCards" runat="server">
                <ItemTemplate>

                    <div class="col-xl-3 col-md-6">
                        <div class="card bg-black-le">
                            <div class="card-body">

                                <div class="d-flex align-items-center justify-content-between">

                                    <div class="text-start">

                                        <p class="mb-1">
                                            <%# Eval("LeaveType") %>
                                        </p>

                                        <h4>
                                            <%# Eval("TotalLeaves") %>
                                        </h4>

                                    </div>

                                </div>

                                <span class="badge bg-secondary-transparent">Remaining Leaves :
                        <%# Convert.ToInt32(Eval("TotalLeaves")) - Convert.ToInt32(Eval("UsedLeaves")) %>

                                </span>

                            </div>
                        </div>
                    </div>

                </ItemTemplate>
            </asp:Repeater>

                <!-- /Leaves Info -->

                <!-- Leaves list -->
                <div class="card">
                    <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
                        <div class="d-flex">
                            <h5 class="me-2">Leave List</h5>

                        </div>
                        <div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
                            <div class="me-3">
                            </div>

                        </div>
                    </div>
                    <div class="card-body p-0">
                        <div class="custom-datatable-filter table-responsive">
                            <asp:GridView ID="GridView1"
                                runat="server"
                                AutoGenerateColumns="False"
                                CssClass="table table-hover">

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

                                    <asp:TemplateField HeaderText="No Of Days">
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

                                </Columns>

                            </asp:GridView>
                        </div>
                    </div>
                </div>
                <!-- /Leaves list -->

            
            <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
                <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
                <p>Designed &amp; Developed By <a href="javascript:void(0);" class="text-primary">Dreams</a></p>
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

        <!-- Bootstrap Tagsinput JS -->
        <script src="assets/plugins/bootstrap-tagsinput/bootstrap-tagsinput.js"></script>

        <!-- Custom JS -->
        <script src="assets/js/theme-colorpicker.js"></script>
        <script src="assets/js/script.js"></script>
</asp:Content>
