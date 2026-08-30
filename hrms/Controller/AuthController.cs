public class AuthController
{
    IAuthService service = new AuthService();
    public User SignIn(string email,string password)
    {
        return service.SignIn(email, password);
    }

    public User GoogleLogin(string email)
    {
        return service.GoogleLogin(email);
    }

}