package repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Optional;

import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import model.User;

@Repository
public class UserRepositoryImpl implements UserMapper {

	 @Autowired
	    private DataSource dataSource;

	    @Override
	    public void insertUser(User user) {
	        String sql = "INSERT INTO users (id, name, username, password, email) VALUES (user_seq.nextval, ?, ?, ?, ?)";
	        try (Connection conn = dataSource.getConnection();
	             PreparedStatement pstmt = conn.prepareStatement(sql)) {
	        
	            pstmt.setString(1, user.getName());
	            pstmt.setString(2, user.getUsername());
	            pstmt.setString(3, user.getPassword());
	            pstmt.setString(4, user.getEmail());

	            pstmt.executeUpdate();

	        } catch (Exception e) {
	            e.printStackTrace();
	            throw new RuntimeException("Error inserting user", e);
	        }
	    }

//	    @Override
//	    public Optional<User>  findById(int id) {
//	        String sql = "SELECT username, password, email FROM users WHERE username = ?";
//	        try (Connection conn = dataSource.getConnection();
//	             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//
//	            pstmt.setString(1, username);
//
//	            try (ResultSet rs = pstmt.executeQuery()) {
//	                if (rs.next()) {
//	                    User user = new User();
//	                    user.setUsername(rs.getString("username"));
//	                    user.setPassword(rs.getString("password"));
//	                    user.setEmail(rs.getString("email"));
//	                    return Optional.of(user);
//	                }
//	            }
//	        } catch (Exception e) {
//	            e.printStackTrace();
//	            throw new RuntimeException("Error finding user by username", e);
//	        }
//	        return Optional.empty();
//	    }


		@Override
		public User findById(int id) {
			// TODO Auto-generated method stub
			return null;
		}

}
