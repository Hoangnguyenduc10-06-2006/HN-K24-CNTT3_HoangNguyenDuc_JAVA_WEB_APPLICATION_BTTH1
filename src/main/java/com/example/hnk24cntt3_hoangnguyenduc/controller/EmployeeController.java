package com.example.hnk24cntt3_hoangnguyenduc.controller;

import com.example.hnk24cntt3_hoangnguyenduc.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.List;

@Controller
public class EmployeeController {

    @GetMapping("/employees")
    public String getEmployees(Model model) {
        List<Employee> list = new ArrayList<>();
        list.add(new Employee(1, "Nguyen Van A", 12000));
        list.add(new Employee(2, "Tran Thi B", 8000));
        list.add(new Employee(3, "Le Van C", 15000));
        model.addAttribute("employeeList", list);
        return "employeeList";
    }
}
