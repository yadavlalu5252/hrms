internal interface IAuthService
{
    User SignIn(string email, string password);
    User GoogleLogin(string email);
}
