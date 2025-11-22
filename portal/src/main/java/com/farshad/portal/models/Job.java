package com.farshad.portal.models;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.context.annotation.Scope;
import org.springframework.format.annotation.DateTimeFormat;
import jakarta.persistence.Entity;
import org.springframework.stereotype.Component;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Scope("prototype")
@Component
public class Job {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Integer id;

    @NotBlank(message = "عنوان شغل نمی‌تواند خالی باشد")
    @Size(max = 100, message = "عنوان شغل نمی‌تواند بیشتر از 100 کاراکتر باشد")
    private String title;

    @NotBlank(message = "نام شرکت نمی‌تواند خالی باشد")
    @Size(max = 100, message = "نام شرکت نمی‌تواند بیشتر از 100 کاراکتر باشد")
    private String company;

    @NotBlank(message = "محل شغل نمی‌تواند خالی باشد")
    @Size(max = 50, message = "محل شغل نمی‌تواند بیشتر از 50 کاراکتر باشد")
    private String location;

    @NotBlank(message = "نوع شغل نمی‌تواند خالی باشد")
    private String type;

    private String icon;

    @NotNull(message = "کلاس نوع شغل نمی‌تواند خالی باشد")
    private String typeClass;

    private String typeIcon;

    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    private LocalDateTime postDate;

    // فیلدهای اضافی برای فیلترها
    private String experience;
    private String category;
    private String salaryRange;

    // فیلدهای اضافی برای جستجو
    private String keyword;
    private String city;

    // سازنده با تمام فیلدهای اصلی
    public Job(Integer id, String title, String company, String location, String type,
               String icon, String typeClass, String typeIcon, LocalDateTime postDate) {
        this.id = id;
        this.title = title;
        this.company = company;
        this.location = location;
        this.type = type;
        this.icon = icon;
        this.typeClass = typeClass;
        this.typeIcon = typeIcon;
        this.postDate = postDate;
    }

    // سازنده برای ایجاد شغل جدید
    public Job(String title, String company, String location, String type,
               String icon, String typeClass, String typeIcon) {
        this.title = title;
        this.company = company;
        this.location = location;
        this.type = type;
        this.icon = icon;
        this.typeClass = typeClass;
        this.typeIcon = typeIcon;
        this.postDate = LocalDateTime.now();
    }

    // Getters and Setters

    // متد کمکی برای نمایش تاریخ به صورت متن
    public String getFormattedPostDate() {
        if (postDate == null) {
            return "";
        }

        LocalDateTime now = LocalDateTime.now();
        long days = java.time.Duration.between(postDate, now).toDays();

        if (days == 0) {
            long hours = java.time.Duration.between(postDate, now).toHours();
            if (hours == 0) {
                long minutes = java.time.Duration.between(postDate, now).toMinutes();
                return minutes <= 1 ? "همین الان" : minutes + " دقیقه پیش";
            }
            return hours <= 1 ? "1 ساعت پیش" : hours + " ساعت پیش";
        } else if (days == 1) {
            return "دیروز";
        } else if (days < 7) {
            return days + " روز پیش";
        } else if (days < 30) {
            long weeks = days / 7;
            return weeks <= 1 ? "1 هفته پیش" : weeks + " هفته پیش";
        } else if (days < 365) {
            long months = days / 30;
            return months <= 1 ? "1 ماه پیش" : months + " ماه پیش";
        } else {
            long years = days / 365;
            return years <= 1 ? "1 سال پیش" : years + " سال پیش";
        }
    }

    // متدهای استاتیک برای ایجاد نمونه‌های از پیش تعریف شده
    public static Job createSalesManager() {
        return new Job(
                1,
                "مدیر فروش",
                "شرکت ABC",
                "تهران",
                "پاره وقت",
                "fas fa-bullhorn",
                "bg-success",
                "fas fa-clock",
                LocalDateTime.now().minusDays(2)
        );
    }

    public static Job createUXDesigner() {
        return new Job(
                2,
                "طراح UI/UX",
                "استارتاپ XYZ",
                "تهران",
                "تمام وقت",
                "fas fa-paint-brush",
                "bg-info",
                "fas fa-business-time",
                LocalDateTime.now().minusDays(5)
        );
    }

    public static Job createSoftwareEngineer() {
        return new Job(
                3,
                "مهندس نرم‌افزار",
                "شرکت TechCorp",
                "کرج",
                "پروژه‌ای",
                "fas fa-laptop-code",
                "bg-warning",
                "fas fa-tasks",
                LocalDateTime.now().minusDays(1)
        );
    }

    @Override
    public String toString() {
        return "Job{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", company='" + company + '\'' +
                ", location='" + location + '\'' +
                ", type='" + type + '\'' +
                ", postDate=" + postDate +
                '}';
    }
}
