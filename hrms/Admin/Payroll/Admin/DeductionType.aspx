<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="DeductionType.aspx.cs" Inherits="HRMS.Admin.Payroll.Admin.DeductionType" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


            <!-- Breadcrumb -->
            <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
                <div class="my-auto mb-2">
                    <h2 class="mb-1">Deduction Types</h2>
                    <nav>
                        <ol class="breadcrumb mb-0">
                            <li class="breadcrumb-item">
                                <a href="#"><i class="ti ti-smart-home"></i></a>
                            </li>
                            <li class="breadcrumb-item">Payroll</li>
                            <li class="breadcrumb-item active">Deduction Types</li>
                        </ol>
                    </nav>
                </div>

                <div>
                    <asp:LinkButton ID="btn_add_earning_type"
                        runat="server"
                        CssClass="btn btn-primary"
                        data-bs-toggle="modal"
                        data-bs-target="#add_earning_type"
                        
                        >

    <i class="ti ti-circle-plus me-1"></i>
    Add Deduction Type

                    </asp:LinkButton>
                </div>
            </div>
            <!-- /Breadcrumb -->

            <div class="card">
                <div class="card-body">

                    <!-- Filters -->
                    <div class="d-flex align-items-center mb-3">

                        <div class="dropdown d-inline-block me-2">

    <button class="btn btn-outline-secondary dropdown-toggle"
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

                                <button class="btn btn-primary dropdown-toggle"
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
                            CssClass="table table-bordered table-hover" OnRowCommand="GridView1_RowCommand" >

                            <Columns>

                                <asp:TemplateField HeaderText="Id">
                                    <ItemTemplate>
                                        <%# Eval("DeductionTypeId") %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Earning Type Name">
                                    <ItemTemplate>
                                        <%# Eval("DeductionsName") %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Action">
                                    
                                    <ItemTemplate>

                                        <asp:HiddenField ID="hidden_earning_type_id"
                                            runat="server"
                                            Value='<%# Eval("DeductionTypeId") %>' />

                                        <asp:LinkButton ID="button_edit"
                                            runat="server"
                                            CssClass="me-2"
                                            CommandName="EditEarningType"
                                            CommandArgument='<%# Eval("DeductionTypeId") %>' Text="Edit" >
                                        </asp:LinkButton>

                                        <asp:LinkButton ID="button_delete"
                                            runat="server"
                                            CommandName="DeleteEarningType"
                                            CommandArgument='<%# Eval("DeductionTypeId") %>'
                                            OnClientClick="return confirm('Delete this Deduction type?');">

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
                <h4 class="modal-title">Add Deduction Type</h4>

                <button type="button"
                    class="btn-close custom-btn-close"
                    data-bs-dismiss="modal">

                    <i class="ti ti-x"></i>

                </button>
            </div>

            <div class="modal-body">

                <div class="mb-3">
                    <label class="form-label">
                        Deduction Name
                    </label>

                    <asp:TextBox ID="txtEarningType"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter Deduction Type Name">
                    </asp:TextBox>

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
    Text="Add Deduction Type"
    CssClass="btn btn-primary"
    OnClick="button_add_earning_type_Click" />

            </div>

        </div>
    </div>
</div>
    <div class="modal fade" id="edit_earning_type">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header">
                <h4 class="modal-title">
                    Edit Deduction Type
                </h4>

                <button type="button"
                    class="btn-close custom-btn-close"
                    data-bs-dismiss="modal">
                </button>
            </div>

            <div class="modal-body">

                <div class="mb-3">

                    <label class="form-label">
                        Deduction Name
                    </label>

                    <asp:TextBox ID="txtEditEarningType"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

            </div>

            <div class="modal-footer">

                <button type="button"
                    class="btn btn-light"
                    data-bs-dismiss="modal">
                    Cancel
                </button>

                <asp:Button ID="btnUpdateEarningType"
                    runat="server"
                    Text="Update"
                    CssClass="btn btn-primary"
                    OnClick="btnUpdateEarningType_Click" />

            </div>

        </div>
    </div>
</div>
</asp:Content>
