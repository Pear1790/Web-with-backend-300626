using ProductApi.Models;

namespace UserApi.Services
{
    public interface IUSERService
    {
        IEnumerable<USER> GetAll();
        USER? GetById(int id);
        USER Create(USER user);
        bool Update(int id, USER user);
        bool Delete(int id);
    }

    public class UserService : IUSERService
    {
        private readonly List<USER> _user = new()
        {
            new USER { user_id = 1, full_name = "นายเอ", email = "AAA@gmail.com", password = "aaaaaaaaaa"},
            new USER { user_id = 2, full_name = "นายแอล", email = "LLL@gmail.com", password = "aaaaaaaaaa"},
            new USER { user_id = 3, full_name = "นายโอ", email = "OOO@gmail.com", password = "aaaaaaaaaa"},
        };

        private int _nextId = 4;

        public IEnumerable<USER> GetAll() => _user;

        public USER? GetById(int id) => _user.FirstOrDefault(p => p.user_id == id);

        public USER Create(USER user)
        {
            user.user_id = _nextId++;
            _user.Add(user);
            return user;
        }

        public bool Update(int id, USER user)
        {
            var existing = GetById(id);
            if (existing is null) return false;

            existing.full_name = user.full_name;
            existing.email = user.email;
            existing.password = user.password;
            return true;
        }

        public bool Delete(int id)
        {
            var existing = GetById(id);
            if (existing is null) return false;
            _user.Remove(existing);
            return true;
        }
    }
}
