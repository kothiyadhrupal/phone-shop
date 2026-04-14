using System.ComponentModel.DataAnnotations;

namespace phoneshop.Models
{
    public class Registration
    {
        public int registration_id { get; set; }

        [Required]
        public string registration_username { get; set; }

        [Required]
        public string registration_password { get; set; }

        [Required]
        public string registration_fullname { get; set; }

        [Required]
        public string registration_address { get; set; }

        [Required]
        public string registration_city { get; set; }

        [Required]
        [EmailAddress]
        public string registration_emailid { get; set; }

        [Required]
        [RegularExpression(@"^\d{10}$", ErrorMessage = "Enter 10 digit number")]
        public string registration_contactno { get; set; }

        [Required]
        public string registration_securityquestion { get; set; }

        [Required]
        public string registration_answer { get; set; }
    }
}