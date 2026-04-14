using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;
using System.Collections.Generic;

public class FeedbackController2 : Controller
{
    string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

    // 🔹 Feedback Form
    public IActionResult Create()
    {
        return View();
    }

    // 🔹 Save Feedback
    [HttpPost]
    public IActionResult Create(Feedback f)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "INSERT INTO feedback (registration_username, f_comment) VALUES (@username,@comment)";
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@username", f.registration_username);
            cmd.Parameters.AddWithValue("@comment", f.f_comment);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        return RedirectToAction("Create");
    }

    // 🔹 LIST
    public IActionResult List()
    {
        List<Feedback> list = new List<Feedback>();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "SELECT * FROM feedback";
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            while (dr.Read())
            {
                list.Add(new Feedback
                {
                    f_id = (int)dr["f_id"],
                    registration_username = dr["registration_username"].ToString(),
                    f_comment = dr["f_comment"].ToString()
                });
            }
        }

        return View(list);
    }

    // 🔹 DELETE (ALAG METHOD)
    public IActionResult Delete(int id)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "DELETE FROM feedback WHERE f_id=@id";
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        return RedirectToAction("List"); // ⚠️ Index nai, tamaru List action chhe
    }
}