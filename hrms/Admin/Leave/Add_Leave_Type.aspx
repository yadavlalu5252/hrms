<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="HRMS.Admin.Leave.WebForm1" %>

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

    

        <!-- Breadcrumb -->
        <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
            <div class="my-auto mb-2">
                <h2 class="mb-1">Leaves</h2>
                <nav>
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="index.html"><i class="ti ti-smart-home"></i></a>
                        </li>
                        <li class="breadcrumb-item">Admin
                        </li>
                        <li class="breadcrumb-item active" aria-current="page">Add LeaveType</li>
                    </ol>
                </nav>
            </div>
            <div class="d-flex my-xl-auto right-content align-items-center flex-wrap ">
                <div class="me-2 mb-2">
                </div>

                <div class="mb-2">
                    <asp:LinkButton ID="btnAddLeaveType"
                        runat="server"
                        CssClass="btn btn-primary d-flex align-items-center"
                        data-bs-toggle="modal"
                        data-bs-target="#add_leave_type">

    <i class="ti ti-plus me-2"></i>Add Leave Type

                    </asp:LinkButton>
                </div>
                <div class="ms-2 head-icons">
                    <a href="javascript:void(0);" class="" data-bs-toggle="tooltip" data-bs-placement="top" data-bs-original-title="Collapse" id="collapse-header">
                        <i class="ti ti-chevrons-up"></i>
                    </a>
                </div>
            </div>
        </div>
        <!-- /Breadcrumb -->



        <div class="card">
            <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
                <h5>LeaveType List</h5>
                <div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
                    <div class="me-3">
                    </div>

                </div>
            </div>
            <div class="card-body p-0">
                <div class="custom-datatable-filter table-responsive">
                    <asp:GridView ID="GridView1"
                        runat="server"
                        CssClass="table table-bordered"
                        AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand">

                        <Columns>

                            <asp:TemplateField HeaderText="Leave Type">
                                <ItemTemplate>
                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("LeaveType") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>

                                    <span class='<%# Eval("Status").ToString() == "Active" 
            ? "badge badge-success-transparent d-inline-flex align-items-center" 
            : "badge badge-danger-transparent d-inline-flex align-items-center" %>'>

                                        <i class="ti ti-point-filled me-1"></i>
                                        <%# Eval("Status") %>

                                    </span>

                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>

                                    <asp:LinkButton ID="button_delete"
                                        runat="server"
                                        CommandName="DeleteLeaveType"
                                        CommandArgument='<%# Eval("LeaveTypeId") %>'
                                        OnClientClick="return confirm('Delete this Leave Type?');">

                                                    <i class="ti ti-trash"></i>

                                    </asp:LinkButton>

                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>

                    </asp:GridView>
                </div>
            </div>
        </div>

    </div>

    <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
        <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
        <p>Designed &amp; Developed By <a href="javascript:void(0);" class="text-primary">Dreams</a></p>
    </div>

    </div>
        <div class="modal fade" id="edit_attendance">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h4 class="modal-title">Edit Attendance</h4>
                        <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <i class="ti ti-x"></i>
                        </button>
                    </div>

                    <div class="modal-body pb-0">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="mb-3">
                                    <label class="form-label">Date</label>
                                    <div class="input-icon position-relative w-100 me-2">
                                        <asp:TextBox ID="txtDate"
                                            runat="server"
                                            CssClass="form-control datetimepicker ps-3"
                                            Text="15 Apr 2025">
                                        </asp:TextBox>
                                        <span class="input-icon-addon">
                                            <i class="ti ti-calendar"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">Check In</label>
                                    <div class="input-icon position-relative w-100">
                                        <asp:TextBox ID="txtCheckIn" runat="server"
                                            CssClass="form-control timepicker ps-3"
                                            Text="09:00 AM">
                                        </asp:TextBox>
                                        <span class="input-icon-addon">
                                            <i class="ti ti-clock-hour-3"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">Check Out</label>
                                    <div class="input-icon position-relative w-100">
                                        <asp:TextBox ID="txtCheckOut" runat="server"
                                            CssClass="form-control timepicker ps-3"
                                            Text="06:45 PM">
                                        </asp:TextBox>
                                        <span class="input-icon-addon">
                                            <i class="ti ti-clock-hour-3"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">Break</label>
                                    <asp:TextBox ID="txtBreak" runat="server"
                                        CssClass="form-control"
                                        Text="30 Min">
                                    </asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">Late</label>
                                    <asp:TextBox ID="txtLate" runat="server"
                                        CssClass="form-control"
                                        Text="32 Min">
                                    </asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-12">
                                <div class="mb-3">
                                    <label class="form-label">Production Hours</label>
                                    <div class="input-icon position-relative w-100">
                                        <asp:TextBox ID="txtProductionHours" runat="server"
                                            CssClass="form-control timepicker ps-3"
                                            Text="8.55 Hrs">
                                        </asp:TextBox>
                                        <span class="input-icon-addon">
                                            <i class="ti ti-clock-hour-3"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-12">
                                <div class="mb-3 ">
                                    <label class="form-label">Status</label>
                                    <asp:DropDownList ID="ddlStatus"
                                        runat="server"
                                        CssClass="select">
                                        <asp:ListItem>Select</asp:ListItem>
                                        <asp:ListItem Selected="True">Present</asp:ListItem>
                                        <asp:ListItem>Absent</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <asp:LinkButton ID="btnCancel" runat="server"
                            CssClass="btn btn-light me-2"
                            data-bs-dismiss="modal">
    Cancel
                        </asp:LinkButton>
                        <asp:Button ID="btnSave"
                            runat="server"
                            Text="Save Changes"
                            CssClass="btn btn-primary" />
                    </div>

                </div>
            </div>
        </div>
    <!-- Add leave type modal  -->
    <div class="modal fade" id="add_leave_type">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title">Add Leave Type</h4>

                    <button type="button"
                        class="btn-close"
                        data-bs-dismiss="modal">
                    </button>
                </div>

                <div class="modal-body">

                    <div class="mb-3">

                        <asp:Label ID="label_leave_type"
                            runat="server"
                            CssClass="form-label"
                            Text="Leave Type">
                        </asp:Label>

                        <asp:TextBox ID="textbox_leave_type"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter Leave Type">
                        </asp:TextBox>

                    </div>

                </div>

                <div class="modal-footer">

                    <asp:Button ID="button_add_leave_type"
                        runat="server"
                        Text="Add"
                        CssClass="btn btn-primary"
                        OnClick="button_add_leave_type_Click" />

                </div>

            </div>
        </div>
    </div>
    <!-- Attendance Report -->
    <div class="modal fade" id="attendance_report">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Attendance</h4>
                    <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal"
                        aria-label="Close">
                        <i class="ti ti-x"></i>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="card shadow-none bg-transparent-light">
                        <div class="card-body pb-1">
                            <div class="row align-items-center">
                                <div class="col-lg-4">
                                    <div class="d-flex align-items-center mb-3">
                                        <span class="avatar avatar-sm avatar-rounded flex-shrink-0 me-2">
                                            <img src="assets/img/profiles/avatar-02.jpg" alt="Img">
                                        </span>
                                        <div>
                                            <h6 class="fw-medium">Anthony Lewis</h6>
                                            <span>UI/UX Team</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-8">
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <div class="mb-3 text-sm-end">
                                                <span>Date</span>
                                                <p class="text-gray-9 fw-medium">15 Apr 2025</p>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <div class="mb-3 text-sm-end">
                                                <span>Punch in at</span>
                                                <p class="text-gray-9 fw-medium">09:00 AM</p>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <div class="mb-3 text-sm-end">
                                                <span>Punch out at</span>
                                                <p class="text-gray-9 fw-medium">06:45 PM</p>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <div class="mb-3 text-sm-end">
                                                <span>Status</span>
                                                <p class="text-gray-9 fw-medium">Present</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="card shadow-none border mb-0">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-xl-3">
                                    <div class="mb-4">
                                        <p class="d-flex align-items-center mb-1">
                                            <i
                                                class="ti ti-point-filled text-dark-transparent me-1"></i>Total
												Working hours
                                        </p>
                                        <h3>12h 36m</h3>
                                    </div>
                                </div>
                                <div class="col-xl-3">
                                    <div class="mb-4">
                                        <p class="d-flex align-items-center mb-1">
                                            <i
                                                class="ti ti-point-filled text-success me-1"></i>Productive Hours
                                        </p>
                                        <h3>08h 36m</h3>
                                    </div>
                                </div>
                                <div class="col-xl-3">
                                    <div class="mb-4">
                                        <p class="d-flex align-items-center mb-1">
                                            <i
                                                class="ti ti-point-filled text-warning me-1"></i>Break hours
                                        </p>
                                        <h3>22m 15s</h3>
                                    </div>
                                </div>
                                <div class="col-xl-3">
                                    <div class="mb-4">
                                        <p class="d-flex align-items-center mb-1">
                                            <i
                                                class="ti ti-point-filled text-info me-1"></i>Overtime
                                        </p>
                                        <h3>02h 15m</h3>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-8 mx-auto">
                                    <div class="progress bg-transparent-dark mb-3" style="height: 24px;">
                                        <div class="progress-bar bg-success rounded me-2" role="progressbar"
                                            style="width: 18%;">
                                        </div>
                                        <div class="progress-bar bg-warning rounded me-2" role="progressbar"
                                            style="width: 5%;">
                                        </div>
                                        <div class="progress-bar bg-success rounded me-2" role="progressbar"
                                            style="width: 28%;">
                                        </div>
                                        <div class="progress-bar bg-warning rounded me-2" role="progressbar"
                                            style="width: 17%;">
                                        </div>
                                        <div class="progress-bar bg-success rounded me-2" role="progressbar"
                                            style="width: 22%;">
                                        </div>
                                        <div class="progress-bar bg-warning rounded me-2" role="progressbar"
                                            style="width: 5%;">
                                        </div>
                                        <div class="progress-bar bg-info rounded me-2" role="progressbar"
                                            style="width: 3%;">
                                        </div>
                                        <div class="progress-bar bg-info rounded" role="progressbar"
                                            style="width: 2%;">
                                        </div>
                                    </div>

                                </div>
                                <div class="co-md-12">
                                    <div class="d-flex align-items-center justify-content-between">
                                        <span class="fs-10">06:00</span>
                                        <span class="fs-10">07:00</span>
                                        <span class="fs-10">08:00</span>
                                        <span class="fs-10">09:00</span>
                                        <span class="fs-10">10:00</span>
                                        <span class="fs-10">11:00</span>
                                        <span class="fs-10">12:00</span>
                                        <span class="fs-10">01:00</span>
                                        <span class="fs-10">02:00</span>
                                        <span class="fs-10">03:00</span>
                                        <span class="fs-10">04:00</span>
                                        <span class="fs-10">05:00</span>
                                        <span class="fs-10">06:00</span>
                                        <span class="fs-10">07:00</span>
                                        <span class="fs-10">08:00</span>
                                        <span class="fs-10">09:00</span>
                                        <span class="fs-10">10:00</span>
                                        <span class="fs-10">11:00</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
       

        <%--<!-- jQuery -->
    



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
    <script src="assets/js/script.js"></script>--%>
</asp:Content>
