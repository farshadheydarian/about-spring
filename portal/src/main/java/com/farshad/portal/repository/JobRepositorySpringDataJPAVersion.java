package com.farshad.portal.repository;
import com.farshad.portal.models.Job;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Component;
import org.springframework.stereotype.Repository;

@Repository
@Component
public interface JobRepositorySpringDataJPAVersion
        extends JpaRepository<Job , Integer> {
}
