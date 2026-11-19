using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using AirLoggerWeb.Models;

namespace AirLoggerWeb.Controllers
{
    public class IncidentsController : Controller
    {
        private readonly AirLoggerDbContext _context;

        public IncidentsController(AirLoggerDbContext context)
        {
            _context = context;
        }

        public async Task<IActionResult> Index()
        {
            var incidents = _context.Incidents
                .Include(i => i.Standart)
                .OrderByDescending(i => i.dateTimeIncident);
            return View(await incidents.ToListAsync());
        }

        public async Task<IActionResult> Details(int? id)
        {
            if (id == null)
                return NotFound();

            var incident = await _context.Incidents
                .Include(i => i.Standart)
                .FirstOrDefaultAsync(m => m.Id_Incident == id);

            if (incident == null)
                return NotFound();

            return View(incident);
        }

        public IActionResult Create()
        {
            ViewData["Id_Standart"] = new SelectList(_context.Standarts, "Id_Standart", "type_Standart");
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("Id_Incident,IndexForm,dateTimeIncident,ContextIncident,Id_Standart")] Incident incident)
        {
            if (ModelState.IsValid)
            {
                _context.Add(incident);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            ViewData["Id_Standart"] = new SelectList(_context.Standarts, "Id_Standart", "type_Standart", incident.Id_Standart);
            return View(incident);
        }

        public async Task<IActionResult> Edit(int? id)
        {
            if (id == null)
                return NotFound();

            var incident = await _context.Incidents.FindAsync(id);
            if (incident == null)
                return NotFound();

            ViewData["Id_Standart"] = new SelectList(_context.Standarts, "Id_Standart", "type_Standart", incident.Id_Standart);
            return View(incident);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("Id_Incident,IndexForm,dateTimeIncident,ContextIncident,Id_Standart")] Incident incident)
        {
            if (id != incident.Id_Incident)
                return NotFound();

            if (ModelState.IsValid)
            {
                try
                {
                    _context.Update(incident);
                    await _context.SaveChangesAsync();
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!_context.Incidents.Any(e => e.Id_Incident == incident.Id_Incident))
                        return NotFound();
                    else
                        throw;
                }
                return RedirectToAction(nameof(Index));
            }
            ViewData["Id_Standart"] = new SelectList(_context.Standarts, "Id_Standart", "type_Standart", incident.Id_Standart);
            return View(incident);
        }

        public async Task<IActionResult> Delete(int? id)
        {
            if (id == null)
                return NotFound();

            var incident = await _context.Incidents
                .Include(i => i.Standart)
                .FirstOrDefaultAsync(m => m.Id_Incident == id);

            if (incident == null)
                return NotFound();

            return View(incident);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var incident = await _context.Incidents.FindAsync(id);
            if (incident != null)
            {
                _context.Incidents.Remove(incident);
                await _context.SaveChangesAsync();
            }
            return RedirectToAction(nameof(Index));
        }
    }
}
