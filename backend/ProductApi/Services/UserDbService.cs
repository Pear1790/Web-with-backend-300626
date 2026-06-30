using ProductApi.Data;
using ProductApi.Models;

namespace UserApi.Services
{
    public class UserDbService : IUSERService
    {
        private readonly AppDbContext _context;

        public UserDbService(AppDbContext context)
        {
            _context = context;
        }

        public IEnumerable<USER> GetAll()
        {
            return _context.Users.ToList();
        }

        public USER? GetById(int id)
        {
            return _context.Users.FirstOrDefault(u => u.user_id == id);
        }

        public USER Create(USER user)
        {
            _context.Users.Add(user);
            _context.SaveChanges();
            return user;
        }

        public bool Update(int id, USER user)
        {
            var existing = _context.Users.FirstOrDefault(u => u.user_id == id);
            if (existing is null) return false;

            existing.full_name = user.full_name;
            existing.email = user.email;
            existing.password = user.password;

            _context.SaveChanges();
            return true;
        }

        public bool Delete(int id)
        {
            var existing = _context.Users.FirstOrDefault(u => u.user_id == id);
            if (existing is null) return false;

            _context.Users.Remove(existing);
            _context.SaveChanges();
            return true;
        }
    }
}
