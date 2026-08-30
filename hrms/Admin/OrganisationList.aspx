<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="OrganisationList.aspx.cs" Inherits="HRMS.Admin.OrganisationList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div b-ietxc090g4="" class="content">
        <%--<style>
        #UploadDocumentListTable th,
        #UploadDocumentListTable td {
            text-align: center;
            border-right: none !important;
            border-left: none !important;
        }

    </style>--%>


        <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
            <div class="my-auto mb-2">
                <h2 class="mb-1">Organizations List</h2>
                <nav>
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="index.html"><i class="ti ti-smart-home"></i></a>
                        </li>
                        <li class="breadcrumb-item">Organizations</li>
                        <li class="breadcrumb-item active" aria-current="page">Organizations List</li>
                    </ol>
                </nav>
            </div>
            <div class="d-flex my-xl-auto right-content align-items-center flex-wrap">
                <div class="mb-2">
                    <div class="d-flex my-xl-auto right-content align-items-center">
                        <a class="btn btn-primary d-flex align-items-center" href="/Home/AddOrganisation">
                            <i class="ti ti-circle-plus me-2"></i>Add Organizations
                        </a>
                    </div>
                </div>
                <div class="head-icons ms-2">
                    <a href="javascript:void(0);" class="" data-bs-toggle="tooltip" data-bs-placement="top" data-bs-original-title="Collapse" id="collapse-header">
                        <i class="ti ti-chevrons-up"></i>
                    </a>
                </div>
            </div>
        </div>

        <br>
        <div class="card">
            <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
                <h5 class="mb-0">Organizations List</h5>
            </div>
            <div class="card-body">
                <div id="OrgTable_wrapper" class="dt-container dt-empty-footer">
                    <%--<div class="dt-layout-row">
                        <div class="dt-layout-cell dt-layout-start">
                            <div class="dt-length">
                                <label for="dt-length-0">Row Per Page
                                    <select aria-controls="OrgTable" class="dt-input" id="dt-length-0">
                                        <option value="5">5</option>
                                        <option value="10">10</option>
                                        <option value="25">25</option>
                                        <option value="50">50</option>
                                        <option value="100">100</option>
                                    </select>
                                    Entries</label></div>
                        </div>--%>
                    <%--<div class="dt-layout-cell dt-layout-end">
                            <div class="dt-search">
                                <label for="dt-search-0">Search:</label><input type="search" class="dt-input" id="dt-search-0" placeholder="" aria-controls="OrgTable"></div>
                        </div>--%>
                </div>
                <div class="dt-layout-row dt-layout-table">
                    <div class="custom-datatable-filter table-responsive">
                        <asp:GridView ID="gvOrganizations" runat="server"
                            CssClass="table table-bordered mt-4 dataTable"
                            AutoGenerateColumns="false"
                            GridLines="None"
                            ShowHeaderWhenEmpty="true"
                            DataKeyNames="OrganizationId"
                            OnRowCommand="gvOrganizations_RowCommand"
                            Style="width: 100%;">

                            <HeaderStyle CssClass="thead-light" />

                            <Columns>
                                <%-- Organization Name --%>
                                <asp:BoundField DataField="OrganizationName" HeaderText="OrganizationName" />

                                <%-- Address --%>
                                <asp:BoundField DataField="OrganizationAddress" HeaderText="OrganizationAddress" />

                                <%-- Phone --%>
                                <asp:BoundField DataField="OrganizationPhone" HeaderText="OrganizationPhone" ItemStyle-CssClass="dt-type-numeric" />

                                <%-- Email --%>
                                <asp:BoundField DataField="OrganizationEmail" HeaderText="OrganizationEmail" />

                                <%-- Logo Template Field --%>
                                <asp:TemplateField HeaderText="OrganizationLogo">
                                    <ItemTemplate>
                                        <img src='<%# Eval("OrganizationLogo") %>' alt="Logo" style="width: 100px; height: auto;" />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <%-- Action Buttons Control Panel --%>
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <div class="action-icon d-inline-flex">
                                            <asp:LinkButton ID="lnkDelete" runat="server"
                                                CommandName="DeleteOrg"
                                                CommandArgument='<%# Eval("OrganizationId") %>'
                                                CssClass="text-danger me-2"
                                                CausesValidation="false"
                                                OnClientClick="return confirm('Are you sure to delete this data?');">
                            <i class="ti ti-trash"></i>
                                            </asp:LinkButton>

                                            <asp:LinkButton ID="lnkEdit" runat="server"
                                                CommandName="EditOrg"
                                                CommandArgument='<%# Eval("OrganizationId") %>'
                                                CssClass="text-dark"
                                                CausesValidation="false">
                            <i class="ti ti-edit"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
                <%-- <div class="dt-layout-row">
                        <div class="dt-layout-cell dt-layout-start">
                            <div class="dt-info" aria-live="polite" id="OrgTable_info" role="status">Showing 1 to 1 of 1 entry</div>
                        </div>
                        <div class="dt-layout-cell dt-layout-end">
                            <div class="dt-paging">
                                <nav aria-label="pagination">
                                    <button class="dt-paging-button disabled first" role="link" type="button" aria-controls="OrgTable" aria-disabled="true" aria-label="First" data-dt-idx="first" tabindex="-1">«</button>
                                    <button class="dt-paging-button disabled previous" role="link" type="button" aria-controls="OrgTable" aria-disabled="true" aria-label="Previous" data-dt-idx="previous" tabindex="-1">‹</button>
                                    <button class="dt-paging-button current" role="link" type="button" aria-controls="OrgTable" aria-current="page" data-dt-idx="0">1</button>
                                    <button class="dt-paging-button disabled next" role="link" type="button" aria-controls="OrgTable" aria-disabled="true" aria-label="Next" data-dt-idx="next" tabindex="-1">›</button>
                                    <button class="dt-paging-button disabled last" role="link" type="button" aria-controls="OrgTable" aria-disabled="true" aria-label="Last" data-dt-idx="last" tabindex="-1">»</button></nav>
                            </div>
                        </div>
                    </div>--%>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>

    <script>
        $(document).ready(function () {
            $('#OrgTable').DataTable({
                "paging": true,          // Enable pagination
                "searching": true,       // Enable search functionality
                "lengthChange": true,    // Allow users to change the number of rows per page
                "pageLength": 5,        // Set default rows per page
                "lengthMenu": [5, 10, 25, 50, 100],
                "language": {
                    "lengthMenu": "Row Per Page _MENU_ Entries",
                    "emptyTable": "No records found."
                }
            });
        });
    </script>

    </div>
</asp:Content>
