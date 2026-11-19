using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AirLoggerWeb.Models
{
    [Table("UserException")]
    public class UserException
    {
        [Key]
        [Display(Name = "Код исключения")]
        public int Id { get; set; }

        [Required(ErrorMessage = "Укажите текст сообщения об исключении")]
        [Display(Name = "Сообщение об исключении")]
        public string Message { get; set; } = string.Empty;

        [Display(Name = "Метод-источник (TargetSite)")]
        [StringLength(255)]
        public string? TargetSite { get; set; }

        [Required(ErrorMessage = "Укажите дату и время исключения")]
        [Display(Name = "Дата и время исключения")]
        public DateTime dateTimeExc { get; set; }

        [Display(Name = "Номер формы (IndexForm)")]
        public int? IndexForm { get; set; }
    }
}
