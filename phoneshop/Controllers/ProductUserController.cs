using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;
using System.Collections.Generic;
using System;

public class ProductUserController : Controller
{
    string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

    public IActionResult Index()
    {
        List<Product> list = new List<Product>();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "SELECT * FROM product";
            SqlCommand cmd = new SqlCommand(query, con);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            while (dr.Read())
            {
                Product p = new Product();

                p.product_id = Convert.ToInt32(dr["product_id"]);
                p.product_name = dr["product_name"]?.ToString();
                p.product_image = dr["product_image"]?.ToString();
                p.product_price = Convert.ToInt32(dr["product_price"]);
                p.product_quantity = Convert.ToInt32(dr["product_quantity"]);

                list.Add(p);
            }
        }

        return View(list);
    }

    public IActionResult Details(int id)
    {
        Product p = new Product();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "SELECT * FROM product WHERE product_id=@id";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                p.product_id = Convert.ToInt32(dr["product_id"]);
                p.product_name = dr["product_name"]?.ToString();
                p.product_image = dr["product_image"]?.ToString();
                p.product_price = Convert.ToInt32(dr["product_price"]);
                p.product_description = dr["product_description"]?.ToString();
                p.product_quantity = Convert.ToInt32(dr["product_quantity"]);
            }
        }

        return View(p);
    }

    public IActionResult Edit(int id)
    {
        Product p = new Product();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "SELECT * FROM product WHERE product_id=@id";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                p.product_id = Convert.ToInt32(dr["product_id"]);
                p.product_name = dr["product_name"]?.ToString();
                p.product_image = dr["product_image"]?.ToString();
                p.product_price = Convert.ToInt32(dr["product_price"]);
                p.product_description = dr["product_description"]?.ToString();
                p.product_quantity = Convert.ToInt32(dr["product_quantity"]);
            }
        }

        return View(p);
    }

    [HttpPost]
    public IActionResult Edit(Product p)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "UPDATE product SET product_name=@name, product_image=@img, product_price=@price, product_description=@desc, product_quantity=@qty WHERE product_id=@id";

            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@id", p.product_id);
            cmd.Parameters.AddWithValue("@name", p.product_name);
            cmd.Parameters.AddWithValue("@img", p.product_image);
            cmd.Parameters.AddWithValue("@price", p.product_price);
            cmd.Parameters.AddWithValue("@desc", p.product_description);
            cmd.Parameters.AddWithValue("@qty", p.product_quantity); 

            con.Open();
            cmd.ExecuteNonQuery();
        }

        return RedirectToAction("Index");
    }

    public IActionResult Delete(int id)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "DELETE FROM product WHERE product_id=@id";
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        return RedirectToAction("Index");
    }
}