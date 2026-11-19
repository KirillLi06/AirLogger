using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AirLoggerWeb.Models
{
    [Table("Standart")]
    public class Standart
    {
        [Key]
        [Display(Name = "Код стандарта")]
        public int Id_Standart { get; set; }

        [Required]
        [StringLength(100)]
        [Display(Name = "Наименование и тип стандарта")]
        public string type_Standart { get; set; } = string.Empty;

        [StringLength(150)]
        [Display(Name = "Организация-разработчик")]
        public string? ownerStandart { get; set; }

        [DataType(DataType.Date)]
        [Display(Name = "Дата публикации")]
        public DateTime? datePublicStandart { get; set; }

        [StringLength(500)]
        [Display(Name = "Ссылка на документ (URL)")]
        public string? URL_Standart { get; set; }

        public virtual ICollection<Incident> Incidents { get; set; } = new List<Incident>();
    }
}
