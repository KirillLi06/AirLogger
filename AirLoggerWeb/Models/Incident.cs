using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AirLoggerWeb.Models
{
    [Table("Incident")]
    public class Incident
    {
        [Key]
        [Display(Name = "Код инцидента")]
        public int Id_Incident { get; set; }

        [Display(Name = "Номер формы (IndexForm)")]
        public int? IndexForm { get; set; }

        [Required(ErrorMessage = "Укажите дату и время инцидента")]
        [Display(Name = "Дата и время инцидента")]
        public DateTime dateTimeIncident { get; set; }

        [Display(Name = "Описание контекста инцидента")]
        public string? ContextIncident { get; set; }

        [Required(ErrorMessage = "Выберите стандарт")]
        [Display(Name = "Стандарт")]
        public int Id_Standart { get; set; }

        [ForeignKey("Id_Standart")]
        [Display(Name = "Стандарт")]
        public virtual Standart? Standart { get; set; }
    }
}
