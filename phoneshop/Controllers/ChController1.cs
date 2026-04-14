using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;

namespace phoneshop.Controllers
{
    public class ChController1 : Controller
    {
            string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

            // 🔹 CHANGE PASSWORD PAGE
            public IActionResult ChangePassword()
            {
                // 🔥 LOGIN CHECK
                if (HttpContext.Session.GetString("user_id") == null)
                {
                    return RedirectToAction("Login");
                }

                return View();
            }

            // 🔹 CHANGE PASSWORD POST
            [HttpPost]
            public IActionResult ChangePassword(string old_pwd, string n_pwd, string c_pwd)
            {
                var session = HttpContext.Session.GetString("user_id");

                if (session == null)
                {
                    return RedirectToAction("Login");
                }

                int regId = Convert.ToInt32(session);

                using (SqlConnection con = new SqlConnection(conStr))
                {
                    con.Open();

                    // 🔹 CHECK OLD PASSWORD
                    string check = "SELECT COUNT(*) FROM registration WHERE registration_id=@id AND registration_password=@old";

                    SqlCommand cmdCheck = new SqlCommand(check, con);
                    cmdCheck.Parameters.AddWithValue("@id", regId);
                    cmdCheck.Parameters.AddWithValue("@old", old_pwd);

                    int count = Convert.ToInt32(cmdCheck.ExecuteScalar());

                    if (count > 0)
                    {
                        if (n_pwd == c_pwd)
                        {
                            // 🔹 UPDATE PASSWORD
                            string update = "UPDATE registration SET registration_password=@new WHERE registration_id=@id";

                            SqlCommand cmdUpdate = new SqlCommand(update, con);
                            cmdUpdate.Parameters.AddWithValue("@new", n_pwd);
                            cmdUpdate.Parameters.AddWithValue("@id", regId);

                            cmdUpdate.ExecuteNonQuery();

                            ViewBag.Message = "Password changed successfully ✅";
                        }
                        else
                        {
                            ViewBag.Message = "New password and confirm password not match ❌";
                        }
                    }
                    else
                    {
                        ViewBag.Message = "Old password incorrect ❌";
                    }
                }

                return View();
            }
        }
 }
