<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="Earning.aspx.cs" Inherits="HRMS.Admin.Payroll.Admin.Earning" %>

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
                    <h2 class="mb-1">Earning Types</h2>
                    <nav>
                        <ol class="breadcrumb mb-0">
                            <li class="breadcrumb-item">
                                <a href="#"><i class="ti ti-smart-home"></i></a>
                            </li>
                            <li class="breadcrumb-item">Payroll</li>
                            <li class="breadcrumb-item active">Earning Types</li>
                        </ol>
                    </nav>
                </div>

                <div>
                    <asp:LinkButton ID="btn_add_earning_type"
                        runat="server"
                        CssClass="btn btn-primary"
                        data-bs-toggle="modal"
                        data-bs-target="#add_earning_type">

    <i class="ti ti-circle-plus me-1"></i>
    Add Earning

                    </asp:LinkButton>
                </div>
            </div>
            <!-- /Breadcrumb -->

            <div class="card">
                <div class="card-body">

                    <!-- Filters -->
                    <div class="d-flex align-items-center mb-3">

                        <div class="dropdown d-inline-block me-2">

                            <button class="btn btn-primary dropdown-toggle"
                                type="button"
                                data-bs-toggle="dropdown">
                                Earning

                            </button>

                            <ul class="dropdown-menu">

                                <li>
                                    <asp:LinkButton ID="lnkEarning"
                                        runat="server"
                                        CssClass="dropdown-item">
                Earning
                                    </asp:LinkButton>
                                </li>

                                <li>
                                    <asp:LinkButton ID="lnkEarningType"
                                        runat="server"
                                        CssClass="dropdown-item">
                Earning Type
                                    </asp:LinkButton>
                                </li>

                            </ul>
                            <div class="dropdown d-inline-block">

                                <button class="btn btn-outline-secondary dropdown-toggle"
                                    type="button"
                                    data-bs-toggle="dropdown">
                                    Deduction

                                </button>

                                <ul class="dropdown-menu">

                                    <li>
                                        <asp:LinkButton ID="lnkDeduction"
                                            runat="server"
                                            CssClass="dropdown-item">
                Deduction
                                        </asp:LinkButton>
                                    </li>

                                    <li>
                                        <asp:LinkButton ID="lnkDeductionType"
                                            runat="server"
                                            CssClass="dropdown-item">
                Deduction Type
                                        </asp:LinkButton>
                                    </li>

                                </ul>

                            </div>

                        </div>

                    </div>
                    <!-- /Filters -->

                    <!-- Table -->
                    <div class="table-responsive">

                        <asp:GridView ID="GridView1"
                            runat="server"
                            AutoGenerateColumns="False"
                            CssClass="table table-bordered table-hover"
                            OnRowCommand="GridView1_RowCommand">

                            <Columns>

                                <asp:TemplateField HeaderText="Id">
                                    <ItemTemplate>
                                        <%# Eval("EarningsId") %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Earning">
                                    <ItemTemplate>
                                        <%# Eval("EarningName") %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Earning Percentage">
                                    <ItemTemplate>
                                        <%# Eval("EarningsPercentage") %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Department">
                                    <ItemTemplate>
                                        <%# Eval("DepartmentName") %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Designation">
                                    <ItemTemplate>
                                        <%# Eval("Name") %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Action">
                                    <ItemTemplate>

                                        <asp:HiddenField ID="hidden_earning_id"
                                            runat="server"
                                            Value='<%# Eval("EarningsId") %>' />

                                        <asp:LinkButton ID="button_edit"
                                            runat="server"
                                            CssClass="me-2"
                                            CommandName="EditEarning"
                                            CommandArgument='<%# Eval("EarningsId") %>'>    

                    <i class="ti ti-edit"></i>

                                        </asp:LinkButton>

                                        <asp:LinkButton ID="button_delete"
                                            runat="server"
                                            CommandName="DeleteEarning"
                                            CommandArgument='<%# Eval("EarningsId") %>'
                                            OnClientClick="return confirm('Delete this earning?');">

                    <i class="ti ti-trash"></i>

                                        </asp:LinkButton>

                                    </ItemTemplate>
                                </asp:TemplateField>

                            </Columns>

                        </asp:GridView>

                    </div>
                    <!-- /Table -->

                </div>
            </div>



        <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
            <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
            <p>
                Designed &amp; Developed By
            <a href="#" class="text-primary">Dreams</a>
            </p>
        </div>


    <asp:HiddenField ID="hidden_edit_earning_type_id"
        runat="server" />
    <!-- Add Earning Type Modal -->
    <div class="modal fade" id="add_earning_type">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title">Add Earning</h4>

                    <button type="button"
                        class="btn-close custom-btn-close"
                        data-bs-dismiss="modal">

                        <i class="ti ti-x"></i>

                    </button>
                </div>

                <div class="modal-body">

                    <div class="mb-3">
                        <label class="form-label">
                            Earning Name
                        </label>

                        <asp:DropDownList ID="ddlEarningType"
                            runat="server"
                            CssClass="form-select">
                            <asp:ListItem Text="Select a Earning" Value="" />
                        </asp:DropDownList>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">
                            Earning Percentage
                        </label>

                        <asp:TextBox ID="txtEarnPercentage"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter percentage">
                        </asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">
                            Department
                        </label>

                        <asp:DropDownList ID="ddlDepartment"
                            runat="server"
                            CssClass="form-select">
                            <asp:ListItem Text="Select a Department" Value="" />
                        </asp:DropDownList>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">
                            Designation
                        </label>

                        <asp:DropDownList ID="ddlDesignation"
                            runat="server"
                            CssClass="form-select">
                            <asp:ListItem Text="Select a Designation" Value="" />
                        </asp:DropDownList>
                    </div>

                </div>

                <div class="modal-footer">

                    <button type="button"
                        class="btn btn-light me-2"
                        data-bs-dismiss="modal">
                        Cancel

                    </button>

                    <asp:Button ID="button_add_earning_type"
                        runat="server"
                        Text="Add Earning"
                        CssClass="btn btn-primary"
                        OnClick="button_add_earning_Click" />

                </div>

            </div>
        </div>
    </div>
    <asp:HiddenField ID="hidden_earning_id"
    runat="server" />

<div class="modal fade" id="edit_earning">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header">
                <h4 class="modal-title">
                    Edit Earning
                </h4>

                <button type="button"
                    class="btn-close custom-btn-close"
                    data-bs-dismiss="modal">
                </button>
            </div>

            <div class="modal-body">

                <div class="mb-3">
                    <label class="form-label">
                        Earning Name
                    </label>

                    <asp:DropDownList ID="ddlEditEarningType"
                        runat="server"
                        CssClass="form-select">
                    </asp:DropDownList>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Earning Percentage
                    </label>

                    <asp:TextBox ID="txtEditEarnPercentage"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Department
                    </label>

                    <asp:DropDownList ID="ddlEditDepartment"
                        runat="server"
                        CssClass="form-select">
                    </asp:DropDownList>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Designation
                    </label>

                    <asp:DropDownList ID="ddlEditDesignation"
                        runat="server"
                        CssClass="form-select">
                    </asp:DropDownList>
                </div>

            </div>

            <div class="modal-footer">

                <button type="button"
                    class="btn btn-light"
                    data-bs-dismiss="modal">
                    Cancel
                </button>

                <asp:Button ID="btnUpdateEarning"
                    runat="server"
                    Text="Update"
                    CssClass="btn btn-primary"
                    OnClick="btnUpdateEarning_Click" />

            </div>

        </div>
    </div>
</div>
    
</asp:Content>
