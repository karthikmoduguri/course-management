package com.example.student.repository;

import com.example.student.model.CourseRegistration;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List;

public interface CourseRegistrationRepository extends MongoRepository<CourseRegistration, String> {
    List<CourseRegistration> findByStudentId(String studentId);
}
