<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignIn.aspx.cs" Inherits="hrms.Auth.SignIn" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sign In</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous">
    <script src="https://accounts.google.com/gsi/client" async></script>
</head>
<body>
    <form id="form1" runat="server">

        <div class="container-fluid">
            <div class="row min-vh-100">

                <!-- Left side -->
                <div class="col-md-6 d-flex align-items-center justify-content-center">
                    <img src="../Images/logo.png" alt="Img" />
                </div>

                <!-- Right side -->
                <div class="col-md-6 d-flex align-items-center justify-content-center">
                    <div style="width: 390px;">

                        <div class="text-center mb-4">
                            <img src="../Images/masstech-logo.png"
                                style="width: 200px;"
                                alt="Masstech Business Solutions" />

                            <h2 class="mt-5">Sign In</h2>

                            <p>Please enter your details to sign in</p>
                        </div>

                        <!-- Email -->
                        <div class="form-group mb-3">
                            <label for="TextBox1">Email Address</label>

                            <asp:TextBox ID="TextBox1"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Enter Email ID"
                                autocomplete="email">
                            </asp:TextBox>
                        </div>

                        <!-- Password -->
                        <div class="form-group mb-2">
                            <label for="TextBox2">Password</label>

                            <asp:TextBox ID="TextBox2"
                                runat="server"
                                TextMode="Password"
                                CssClass="form-control"
                                placeholder="Enter Password">
                            </asp:TextBox>
                        </div>

                        <!-- Remember + Forgot -->
                        <div class="d-flex justify-content-between align-items-center mb-3">

                            <div>
                                <asp:CheckBox ID="CheckBox1"
                                    runat="server"
                                    Text=" Remember Me" />
                            </div>

                            <asp:HyperLink ID="HyperLink1"
                                runat="server">
                            Forgot Password?
                            </asp:HyperLink>

                        </div>

                        <!-- Sign In -->
                        <asp:Button ID="Button1"
                            runat="server"
                            Text="Sign In"
                            CssClass="btn btn-primary w-100"
                            OnClick="Button1_Click" />

                        <!-- Or -->
                        <div class="mt-3 mb-3">
                            Or
                        </div>

                        <!-- Google -->
                        <div id="g_id_onload"
                            data-client_id="34383246463-2dh8vit5vtvkgp5d8bg18s8l0ktc18cl.apps.googleusercontent.com"
                            data-callback="handleCredentialResponse"
                            data-auto_prompt="false">
                        </div>

                        <div class="g_id_signin"
                            data-type="standard"
                            data-size="large"
                            data-theme="outline"
                            data-text="sign_in_with"
                            data-shape="rectangular"
                            data-logo_alignment="left">
                        </div>

                    </div>
                </div>

            </div>
        </div>
        <asp:HiddenField ID="GoogleToken" runat="server" />

        <asp:Button ID="GoogleLogin"
            runat="server"
            Text="Google Login"
            OnClick="GoogleLogin_Click"
            Style="display: none;" />
    </form>
    <script>
        function handleCredentialResponse(response) {
            document.getElementById('<%= GoogleToken.ClientID %>').value = response.credential;
        document.getElementById('<%= GoogleLogin.ClientID %>').click();
        }
    </script>
</body>
</html>
