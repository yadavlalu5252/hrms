<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Manager.Master" AutoEventWireup="true" CodeBehind="Leave_Allocation.aspx.cs" Inherits="HRMS.Admin.Leave.Manager_Temp.Leave_Allocation" %>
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
                                <a href="#"><i class="ti ti-smart-home"></i></a>
                            </li>
                            <li class="breadcrumb-item">Manager</li>
                            <li class="breadcrumb-item active">Department Leave Allocation</li>
                        </ol>
                    </nav>
                </div>

                <div class="d-flex my-xl-auto right-content align-items-center flex-wrap">
                    <div class="dropdown me-2">
                        <a href="javascript:void(0);"
                            class="dropdown-toggle btn btn-white d-inline-flex align-items-center"
                            data-bs-toggle="dropdown">
                            <i class="ti ti-file-export me-1"></i>Export
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end p-3">
                            <li>
                                <asp:LinkButton ID="btnPdf"
                                    runat="server"
                                    CssClass="dropdown-item rounded-1">
    <i class="ti ti-file-type-pdf me-1"></i>Export as PDF
                                </asp:LinkButton>
                            </li>
                            <li>
                                <asp:LinkButton ID="btnExcel"
                                    runat="server"
                                    CssClass="dropdown-item rounded-1">
    <i class="ti ti-file-type-xls me-1"></i>Export as Excel
                                </asp:LinkButton>
                            </li>
                        </ul>
                    </div>

                    <div class="ms-2 head-icons">
                        <a href="javascript:void(0);" id="collapse-header">
                            <i class="ti ti-chevrons-up"></i>
                        </a>
                    </div>
                </div>
            </div>
            <!-- /Breadcrumb -->

            <!-- Table Card -->
            <div class="card">
                <div class="card-header">
                    <h5>Department Leave Details</h5>
                </div>

                <div class="card-body">

                    <div class="custom-datatable-filter table-responsive">
                        <asp:GridView ID="GridView1"
                            runat="server"
                            CssClass="table table-bordered"
                            AutoGenerateColumns="False"
                            OnRowCommand="GridView1_RowCommand">

                            <Columns>

                                <asp:TemplateField HeaderText="Department Name">
                                    <ItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("DepartmentName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Leave Type">
                                    <ItemTemplate>
                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("LeaveType") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="No. of Leaves">
                                    <ItemTemplate>
                                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("LeavesCount") %>'></asp:Label>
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
                                            runat="server" CommandName="DeleteLeave" CommandArgument='<%# Eval("DepartmentLeavesId") %>' >
                                                <i class="ti ti-trash"></i>
                                        </asp:LinkButton>

                                    </ItemTemplate>
                                </asp:TemplateField>

                            </Columns>

                        </asp:GridView>
                    </div>

                </div>
            </div>

      

        <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
            <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
            <p>Designed &amp; Developed By <a href="#" class="text-primary">Dreams</a></p>
        </div>
    
</asp:Content>
