using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;

namespace phoneshop.Controllers
{
    public class RegistrationController : Controller
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

        public IActionResult Create()
        {
            return View();
        }

        [HttpPost]
        public IActionResult Create(Registration r)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "INSERT INTO registration VALUES (@u,@p,@f,@a,@c,@e,@cn,@q,@ans)";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@u", r.registration_username);
                cmd.Parameters.AddWithValue("@p", r.registration_password);
                cmd.Parameters.AddWithValue("@f", r.registration_fullname);
                cmd.Parameters.AddWithValue("@a", r.registration_address);
                cmd.Parameters.AddWithValue("@c", r.registration_city);
                cmd.Parameters.AddWithValue("@e", r.registration_emailid);
                cmd.Parameters.AddWithValue("@cn", r.registration_contactno);
                cmd.Parameters.AddWithValue("@q", r.registration_securityquestion);
                cmd.Parameters.AddWithValue("@ans", r.registration_answer);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            ViewBag.msg = "Registration Successful";
            return View();
        }
    }
}