using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using AirLoggerWeb.Models;

namespace AirLoggerWeb.Controllers
{
    public class UserExceptionsController : Controller
    {
        private readonly AirLoggerDbContext _context;

        public UserExceptionsController(AirLoggerDbContext context)
        {
            _context = context;
        }

        public async Task<IActionResult> Index()
        {
            return View(await _context.UserExceptions.OrderByDescending(e => e.dateTimeExc).ToListAsync());
        }

        public async Task<IActionResult> Details(int? id)
        {
            if (id == null)
                return NotFound();

            var userException = await _context.UserExceptions.FirstOrDefaultAsync(m => m.Id == id);
            if (userException == null)
                return NotFound();

            return View(userException);
        }

        public IActionResult Create()
        {
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("Id,Message,TargetSite,dateTimeExc,IndexForm")] UserException userException)
        {
            if (ModelState.IsValid)
            {
                _context.Add(userException);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            return View(userException);
        }

        public async Task<IActionResult> Edit(int? id)
        {
            if (id == null)
                return NotFound();

            var userException = await _context.UserExceptions.FindAsync(id);
            if (userException == null)
                return NotFound();

            return View(userException);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("Id,Message,TargetSite,dateTimeExc,IndexForm")] UserException userException)
        {
            if (id != userException.Id)
                return NotFound();

            if (ModelState.IsValid)
            {
                try
                {
                    _context.Update(userException);
                    await _context.SaveChangesAsync();
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!_context.UserExceptions.Any(e => e.Id == userException.Id))
                        return NotFound();
                    else
                        throw;
                }
                return RedirectToAction(nameof(Index));
            }
            return View(userException);
        }

        public async Task<IActionResult> Delete(int? id)
        {
            if (id == null)
                return NotFound();

            var userException = await _context.UserExceptions.FirstOrDefaultAsync(m => m.Id == id);
            if (userException == null)
                return NotFound();

            return View(userException);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var userException = await _context.UserExceptions.FindAsync(id);
            if (userException != null)
            {
                _context.UserExceptions.Remove(userException);
                await _context.SaveChangesAsync();
            }
            return RedirectToAction(nameof(Index));
        }
    }
}
