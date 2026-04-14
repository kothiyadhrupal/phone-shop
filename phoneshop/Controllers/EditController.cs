using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;

namespace phoneshop.Controllers
{
    public class EditController : Controller
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

        // 🔹 GET EDIT PROFILE
        public IActionResult EditProfile()
        {
            var session = HttpContext.Session.GetString("user_id");

            if (session == null)
            {
                return RedirectToAction("Login", "User");
            }

            Registration r = new Registration();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT * FROM registration WHERE registration_id=@id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", Convert.ToInt32(session));

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    r.registration_id = Convert.ToInt32(dr["registration_id"]);
                    r.registration_username = dr["registration_username"].ToString();
                    r.registration_fullname = dr["registration_fullname"].ToString();
                    r.registration_address = dr["registration_address"].ToString();
                    r.registration_city = dr["registration_city"].ToString();
                    r.registration_emailid = dr["registration_emailid"].ToString();
                    r.registration_contactno = dr["registration_contactno"].ToString();
                }
            }

            return View(r);
        }

        // 🔹 POST EDIT PROFILE
        [HttpPost]
        public IActionResult EditProfile(Registration r)
        {
            var session = HttpContext.Session.GetString("user_id");

            if (session == null)
            {
                return RedirectToAction("Login", "User");
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"UPDATE registration 
                                 SET registration_fullname=@name,
                                     registration_address=@add,
                                     registration_city=@city,
                                     registration_emailid=@email,
                                     registration_contactno=@contact
                                 WHERE registration_id=@id";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@name", r.registration_fullname);
                cmd.Parameters.AddWithValue("@add", r.registration_address);
                cmd.Parameters.AddWithValue("@city", r.registration_city);
                cmd.Parameters.AddWithValue("@email", r.registration_emailid);
                cmd.Parameters.AddWithValue("@contact", r.registration_contactno);
                cmd.Parameters.AddWithValue("@id", Convert.ToInt32(session));

                con.Open();
                cmd.ExecuteNonQuery();
            }

            ViewBag.Message = "Profile Updated Successfully ✅";
            return View(r);
        }
    }
}