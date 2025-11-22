package com.farshad.portal;

import com.farshad.portal.models.Job;
import com.farshad.portal.repository.JobRepositorySpringDataJPAVersion;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.ApplicationContext;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@EnableJpaRepositories(basePackages = {"com.farshad.portal.repository", "com.farshad.portal.models"})

public class JobPortalApplication {

	public static void main(String[] args) {
		ApplicationContext context=SpringApplication.run(JobPortalApplication.class, args);
        Job job1=context.getBean(Job.class);
        Job job2=context.getBean(Job.class);
        Job job3=context.getBean(Job.class);

        JobRepositorySpringDataJPAVersion repository=context.getBean(JobRepositorySpringDataJPAVersion.class);

        repository.save(job1);
        repository.save(job2);
        repository.save(job3);

    }

}
