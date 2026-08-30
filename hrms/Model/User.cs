using System;

public class User
{
    public int UserId { get; set; }
    public string Email { get; set; }
    public string PasswordHash { get; set; }
    public int? RoleId { get; set; }
    public string RoleName { get; set; }
    public string Status { get; set; }

}