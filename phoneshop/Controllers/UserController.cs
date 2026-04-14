using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;

namespace phoneshop.Controllers
{
    public class UserController : Controller
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";
        public IActionResult AdminList()
        {
            List<Registration> list = new List<Registration>();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT registration_id,
                                        registration_username,
                                        registration_fullname,
                                        registration_address,
                                        registration_city,
                                        registration_emailid,
                                        registration_contactno,
                                        registration_securityquestion,
                                        registration_answer
                                 FROM registration";

                SqlCommand cmd = new SqlCommand(query, con);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    list.Add(new Registration
                    {
                        registration_id = (int)dr["registration_id"],
                        registration_username = dr["registration_username"].ToString(),
                        registration_fullname = dr["registration_fullname"].ToString(),
                        registration_address = dr["registration_address"].ToString(),
                        registration_city = dr["registration_city"].ToString(),
                        registration_emailid = dr["registration_emailid"].ToString(),
                        registration_contactno = dr["registration_contactno"].ToString(),
                        registration_securityquestion = dr["registration_securityquestion"].ToString(),
                        registration_answer = dr["registration_answer"].ToString()
                    });
                }
            }

            return View(list);
        }

        [HttpPost]
        public IActionResult Delete(int id)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "DELETE FROM registration WHERE registration_id=@id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            return RedirectToAction("AdminList");
        }
    }
}