package repository;

import model.User;

public interface UserMapper {
    void insertUser(User user);
    User findById(int id);
}
