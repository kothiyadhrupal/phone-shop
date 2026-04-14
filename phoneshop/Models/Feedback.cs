using Microsoft.AspNetCore.Mvc;

namespace phoneshop.Models
{
    public class Feedback
    {
        public int f_id { get; set; }
        public string registration_username { get; set; }
        public string f_comment { get; set; }
    }
}
