using Microsoft.EntityFrameworkCore;

namespace AirLoggerWeb.Models
{
    public class AirLoggerDbContext : DbContext
    {
        public AirLoggerDbContext(DbContextOptions<AirLoggerDbContext> options)
            : base(options)
        {
        }

        public virtual DbSet<UserException> UserExceptions { get; set; } = null!;
        public virtual DbSet<Standart> Standarts { get; set; } = null!;
        public virtual DbSet<Incident> Incidents { get; set; } = null!;

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<UserException>(entity =>
            {
                entity.ToTable("UserException");
                entity.HasKey(e => e.Id);
            });

            modelBuilder.Entity<Standart>(entity =>
            {
                entity.ToTable("Standart");
                entity.HasKey(e => e.Id_Standart);
            });

            modelBuilder.Entity<Incident>(entity =>
            {
                entity.ToTable("Incident");
                entity.HasKey(e => e.Id_Incident);
                entity.HasOne(d => d.Standart)
                    .WithMany(p => p.Incidents)
                    .HasForeignKey(d => d.Id_Standart)
                    .OnDelete(DeleteBehavior.ClientSetNull)
                    .HasConstraintName("FK_Incident_Standart");
            });
        }
    }
}
