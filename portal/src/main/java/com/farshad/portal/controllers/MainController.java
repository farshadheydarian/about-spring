package com.farshad.portal.controllers;
import com.farshad.portal.models.Job;
import com.farshad.portal.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@RestController
//@RequestMapping("/jobs")
public class MainController {
    @Autowired
    private JobService jobService;

    // نمایش صفحه اصلی با مشاغل برتر
    @GetMapping({"/" , "/home"})
    public List<Job> showHomePage(Model model) {
        List<Job> featuredJobs = new ArrayList<>();
        featuredJobs.add(Job.createSalesManager());
        featuredJobs.add(Job.createUXDesigner());
        featuredJobs.add(Job.createSoftwareEngineer());

        model.addAttribute("jobList", featuredJobs);
        //return "allJobs";
        return featuredJobs;
    }

    // نمایش صفحه همه مشاغل
    @GetMapping("/all")
    public String showAllJobs(
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String city,
            @RequestParam(required = false) String experience,
            Model model) {

        System.out.println("in all job show");
        List<Job> allJobs = new ArrayList<>();
        allJobs.add(Job.createSalesManager());
        allJobs.add(Job.createUXDesigner());
        allJobs.add(Job.createSoftwareEngineer());

        // اضافه کردن مشاغل بیشتر برای نمایش
        allJobs.add(new Job(4, "توسعه‌دهنده فرانت‌اند", "شرکت WebTech", "تهران",
                "تمام وقت", "fas fa-code", "bg-info", "fas fa-business-time",
                LocalDateTime.now().minusDays(3)));

        allJobs.add(new Job(5, "مدیر پروژه", "شرکت ProjectPlus", "مشهد",
                "پاره وقت", "fas fa-tasks", "bg-success", "fas fa-clock",
                LocalDateTime.now().minusDays(7)));

        model.addAttribute("jobList", allJobs);
        model.addAttribute("jobCount", allJobs.size());
        return "allJobs";
    }

    // نمایش جزئیات یک شغل خاص
    @GetMapping("/{id}")
    public String showJobDetails(@PathVariable Integer id, Model model) {
        // در یک پروژه واقعی، این اطلاعات را از دیتابیس می‌خوانید
        Job job = null;

        switch (id) {
            case 1:
                job = Job.createSalesManager();
                break;
            case 2:
                job = Job.createUXDesigner();
                break;
            case 3:
                job = Job.createSoftwareEngineer();
                break;
            default:
                // شغل پیش‌فرض
                job = Job.createSalesManager();
        }

        model.addAttribute("job", job);
        return "jobDetails";
    }

    // نمایش فرم ایجاد شغل جدید
    @GetMapping("/new")
    public String showCreateJobForm(Model model) {
        model.addAttribute("job", new Job());
        return "jobForm";
    }

    // پردازش فرم ایجاد شغل جدید
    @PostMapping
    public String createJob(@ModelAttribute Job job) {
        // در یک پروژه واقعی، این شغل را در دیتابیس ذخیره می‌کنید
        System.out.println("Job created: " + job);
        return "redirect:/jobs";
    }

    // نمایش فرم ویرایش شغل
    @GetMapping("/edit/{id}")
    public String showEditJobForm(@PathVariable Integer id, Model model) {
        Job job = null;

        switch (id) {
            case 1:
                job = Job.createSalesManager();
                break;
            case 2:
                job = Job.createUXDesigner();
                break;
            case 3:
                job = Job.createSoftwareEngineer();
                break;
            default:
                job = Job.createSalesManager();
        }

        model.addAttribute("job", job);
        return "jobForm";
    }

    // پردازش فرم ویرایش شغل
    @PostMapping("/update/{id}")
    public String updateJob(@PathVariable Integer id, @ModelAttribute Job job) {
        // در یک پروژه واقعی، این شغل را در دیتابیس به‌روزرسانی می‌کنید
        job.setId(id);
        System.out.println("Job updated: " + job);
        return "redirect:/jobs";
    }

    // حذف شغل
    @GetMapping("/delete/{id}")
    public String deleteJob(@PathVariable Integer id) {
        // در یک پروژه واقعی، این شغل را از دیتابیس حذف می‌کنید
        System.out.println("Job deleted with id: " + id);
        return "redirect:/jobs";
    }

    @RequestMapping("search")
    public String searchHandle(){
        return "searchPage";
    }

    @RequestMapping("topJobs")
    public String topJobsHandle(){
        return "topJobs";
    }

    @RequestMapping("logIn")
    public String logInHandle(){
        return "logIn";
    }

    @RequestMapping("signUp")
    public String signUpHandle(){
        return "signUp";
    }
}