package repository;

import java.util.Optional;
import model.User;

public interface UserRepository {
    // 회원가입을 위해 새 사용자 저장
    void insertUser(User user);

    // 로그인 시 사용자 이름으로 DB에서 조회
    Optional<User> findByUsername(String username);

	void save(User user);
}
