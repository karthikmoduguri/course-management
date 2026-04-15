package com.example.student.controller;

import com.example.student.model.Course;
import com.example.student.repository.CourseRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class CourseController {

    @Autowired
    private CourseRepository courseRepo;

    @GetMapping("/add-course")
    public String showAddCourseForm(Model model, HttpSession session) {
        if (session.getAttribute("admin") == null) {
            return "redirect:/admin/login";
        }
        model.addAttribute("course", new Course()); // 💡 Add this line
        return "add-course";
    }

    @PostMapping("/add-course")
    public String addCourse(@ModelAttribute Course course, HttpSession session) {
        if (session.getAttribute("admin") == null) {
            return "redirect:/admin/login";
        }
        courseRepo.save(course);
        return "redirect:/admin/view-courses";
    }

    @GetMapping("/delete-course/{id}")
    public String deleteCourse(@PathVariable String id, HttpSession session) {
        if (session.getAttribute("admin") == null) {
            return "redirect:/admin/login";
        }
        courseRepo.deleteById(id);
        return "redirect:/admin/view-courses";
    }

    @GetMapping("/edit-course/{id}")
    public String showEditCourseForm(@PathVariable String id, Model model, HttpSession session) {
        if (session.getAttribute("admin") == null) {
            return "redirect:/admin/login";
        }

        Course course = courseRepo.findById(id).orElse(null);
        if (course == null) {
            return "redirect:/admin/view-courses";
        }

        model.addAttribute("course", course);
        return "edit-course";
    }

    @PostMapping("/edit-course/{id}")
    public String updateCourse(@PathVariable String id, @ModelAttribute Course updatedCourse, HttpSession session) {
        if (session.getAttribute("admin") == null) {
            return "redirect:/admin/login";
        }

        Course existingCourse = courseRepo.findById(id).orElse(null);
        if (existingCourse != null) {
            existingCourse.setName(updatedCourse.getName()); // only update name
            courseRepo.save(existingCourse);
        }

        return "redirect:/admin/view-courses";
    }


    @GetMapping("/view-courses")
    public String viewCourses(Model model, HttpSession session) {
        if (session.getAttribute("admin") == null) {
            return "redirect:/admin/login";
        }
        model.addAttribute("courses", courseRepo.findAll());
        return "view-courses";
    }
}
