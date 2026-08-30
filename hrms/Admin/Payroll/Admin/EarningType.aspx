<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="EarningType.aspx.cs" Inherits="HRMS.Admin.Payroll.Admin.EarningType" %>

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


    <!-- Top Buttons -->
    <div class="d-flex justify-content-between align-items-center mb-4">

        <div>

            <asp:Button ID="btnEarning"
                runat="server"
                Text="Earning"
                CssClass="btn btn-primary me-2" />

            <asp:Button ID="btnDeduction"
                runat="server"
                Text="Deduction"
                CssClass="btn btn-outline-secondary" />

        </div>

        <div>
            <a href="javascript:void(0);"
                class="btn btn-primary d-flex align-items-center"
                data-bs-toggle="modal"
                data-bs-target="#add_earning_type">

                <i class="ti ti-circle-plus me-2"></i>
                Add Earning Type

            </a>
        </div>

    </div>

    <!-- Grid -->
    <div class="card">

        <div class="card-body p-0">

            <div class="custom-datatable-filter table-responsive">

                <asp:GridView ID="GridView1"
                    runat="server"
                    CssClass="table table-bordered"
                    AutoGenerateColumns="False"
                    OnRowCommand="GridView1_RowCommand" UseAccessibleHeader="true">

                    <Columns>

                        <asp:TemplateField HeaderText="Id">
                            <ItemTemplate>
                                <asp:Label ID="lblId"
                                    runat="server"
                                    Text='<%# Eval("EarntypeId") %>'>
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Earning Type Name">
                            <ItemTemplate>
                                <asp:Label ID="lblEarning"
                                    runat="server"
                                    Text='<%# Eval("EarningName") %>'>
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>

                                <asp:LinkButton ID="btnEdit"
                                    runat="server"
                                    CausesValidation="false"
                                    UseSubmitBehavior="false"
                                    CommandName="EditRow"
                                    CommandArgument='<%# Eval("EarntypeId") %>'>
            Edit
                                </asp:LinkButton>

                                <asp:LinkButton ID="btnDelete"
                                    runat="server"
                                    CausesValidation="false"
                                    UseSubmitBehavior="false"
                                    CommandName="DeleteRow"
                                    CommandArgument='<%# Eval("EarntypeId") %>'>
    Delete
                                </asp:LinkButton>

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>



    <!-- Footer -->
    <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
        <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
        <p>Designed &amp; Developed By <a href="#" class="text-primary">Dreams</a></p>
    </div>
    <div class="modal fade" id="add_earning_type">
        <div class="modal-dialog modal-dialog-centered modal-md">
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title">Add Earning Type</h4>

                    <button type="button"
                        class="btn-close custom-btn-close"
                        data-bs-dismiss="modal">

                        <i class="ti ti-x"></i>

                    </button>
                </div>

                <div class="modal-body pb-0">

                    <div class="row">

                        <div class="col-md-12">

                            <div class="mb-3">

                                <label class="form-label">
                                    Earning Name
                                </label>

                                <asp:TextBox ID="txtEarningName"
                                    runat="server"
                                    CssClass="form-control"
                                    placeholder="Enter Earning Type Name">
                                </asp:TextBox>

                            </div>

                        </div>

                    </div>

                </div>

                <div class="modal-footer">

                    <button type="button"
                        class="btn btn-white border me-2"
                        data-bs-dismiss="modal">
                        Cancel

                    </button>

                    <asp:Button ID="btnSave"
                        runat="server"
                        Text="Add Earning Type"
                        CssClass="btn btn-primary"
                        OnClick="btnSave_Click" />

                </div>

            </div>
        </div>
    </div>


    <div class="modal fade" id="edit_earning_type">
        <div class="modal-dialog modal-dialog-centered modal-md">
            <div class="modal-content">

                <div class="modal-header">

                    <h4 class="modal-title">Edit Earning Type
                    </h4>

                    <button type="button"
                        class="btn-close custom-btn-close"
                        data-bs-dismiss="modal">

                        <i class="ti ti-x"></i>

                    </button>

                </div>

                <div class="modal-body pb-0">

                    <asp:HiddenField ID="hdnEarningTypeId"
                        runat="server" />

                    <div class="row">

                        <div class="col-md-12">

                            <div class="mb-3">

                                <label class="form-label">
                                    Earning Name
                                </label>

                                <asp:TextBox ID="txtEditEarningName"
                                    runat="server"
                                    CssClass="form-control">
                                </asp:TextBox>

                            </div>

                        </div>

                    </div>

                </div>

                <div class="modal-footer">

                    <button type="button"
                        class="btn btn-white border me-2"
                        data-bs-dismiss="modal">
                        Cancel

                    </button>

                    <asp:Button ID="btnUpdate"
                        runat="server"
                        Text="Update"
                        CssClass="btn btn-primary"
                        OnClick="btnUpdate_Click" />

                </div>

            </div>
        </div>
    </div>
    <div class="modal fade" id="delete_modal">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-body text-center">

                    <span class="avatar avatar-xl bg-transparent-danger text-danger mb-3">
                        <i class="ti ti-trash-x fs-36"></i>
                    </span>

                    <h4 class="mb-1">Confirm Delete
                    </h4>

                    <p class="mb-3">
                        You want to delete this Earning Type.
                    </p>

                    <asp:HiddenField ID="hdnDeleteId"
                        runat="server" />

                    <div class="d-flex justify-content-center">

                        <button type="button"
                            class="btn btn-light me-3"
                            data-bs-dismiss="modal">
                            Cancel

                        </button>

                        <asp:Button ID="btnDeleteConfirm"
                            runat="server"
                            Text="Yes, Delete"
                            CssClass="btn btn-danger"
                            OnClick="btnDeleteConfirm_Click" />

                    </div>

                </div>

            </div>
        </div>
    </div>
</asp:Content>
