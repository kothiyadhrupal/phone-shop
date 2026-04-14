using System.ComponentModel.DataAnnotations;

namespace phoneshop.Models
{
    public class Product
    {
        public int product_id { get; set; }

        [Required]
        public int category_id { get; set; }

        [Required]
        public string product_name { get; set; }

        public string product_image { get; set; }

        public int product_price { get; set; }

        public int product_quantity { get; set; }

        public string product_description { get; set; }
    }
}