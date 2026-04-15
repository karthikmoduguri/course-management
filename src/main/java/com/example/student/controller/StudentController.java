package com.example.student.controller;

import com.example.student.model.Course;
import com.example.student.model.CourseRegistration;
import com.example.student.model.Student;
import com.example.student.repository.CourseRegistrationRepository;
import com.example.student.repository.CourseRepository;
import com.example.student.repository.StudentRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/student")
public class StudentController {

    @Autowired
    private StudentRepository studentRepo;

    @Autowired
    private CourseRepository courseRepo;

    @Autowired
    private CourseRegistrationRepository courseRegistrationRepo;

    // Student Registration
    @GetMapping("/register")
    public String showRegisterForm() {
        return "student/register";
    }

    @PostMapping("/register")
    public String registerStudent(@ModelAttribute Student student) {
        studentRepo.save(student);
        return "redirect:/student/login";
    }

    // Student Login
    @GetMapping("/login")
    public String showLoginForm() {
        return "student/login";
    }

    @PostMapping("/login")
    public String loginStudent(@RequestParam String email, @RequestParam String password, HttpSession session) {
        Student student = studentRepo.findByEmail(email);
        if (student != null && student.getPassword().equals(password)) {
            session.setAttribute("student", student);
            return "redirect:/student/dashboard";
        }
        return "redirect:/student/login?error=true";
    }

    @GetMapping("/choose-course")
    public String showChooseCoursePage(Model model, HttpSession session) {
        Student student = (Student) session.getAttribute("student");
        if (student == null) {
            return "redirect:/student/login";
        }
        model.addAttribute("courses", courseRepo.findAll());
        return "student/choose-course";
    }

    // Student Dashboard
    @GetMapping("/dashboard")
    public String studentDashboard(Model model, HttpSession session) {
        Student student = (Student) session.getAttribute("student");
        if (student == null) {
            return "redirect:/student/login";
        }

        model.addAttribute("student", student);
        model.addAttribute("courses", courseRepo.findAll());

        // Fetch registered courses
        List<CourseRegistration> registrations = courseRegistrationRepo.findByStudentId(student.getId());

        // Attach course details to each registration
        for (CourseRegistration reg : registrations) {
            Course course = courseRepo.findById(reg.getCourseId()).orElse(null);
            reg.setCourse(course); // This requires a `Course` field in CourseRegistration
        }

        model.addAttribute("registeredCourses", registrations);

        return "student/dashboard";
    }


    // Register for a Course
    @PostMapping("/register-course")
    public String registerCourse(@RequestParam String courseId, HttpSession session) {
        Student student = (Student) session.getAttribute("student");
        if (student == null) {
            return "redirect:/student/login";
        }
        CourseRegistration courseRegistration = new CourseRegistration();
        courseRegistration.setStudentId(student.getId());
        courseRegistration.setCourseId(courseId);
        courseRegistrationRepo.save(courseRegistration);
        return "redirect:/student/dashboard";
    }

    // View Registered Courses
    @GetMapping("/registered-courses")
    public String viewRegisteredCourses(Model model, HttpSession session) {
        Student student = (Student) session.getAttribute("student");
        if (student == null) {
            return "redirect:/student/login";
        }
        model.addAttribute("student", student);
        model.addAttribute("registeredCourses", courseRegistrationRepo.findByStudentId(student.getId()));
        return "student/registered-courses";
    }
}
