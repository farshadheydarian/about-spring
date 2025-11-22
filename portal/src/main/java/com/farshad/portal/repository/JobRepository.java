package com.farshad.portal.repository;

import com.farshad.portal.models.Job;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Repository
public class JobRepository {

    private List<Job> jobList=new ArrayList<>(Arrays.asList(
            Job.createSalesManager(),Job.createUXDesigner(),Job.createSoftwareEngineer()));

    public boolean addJob(Job job){
        if (job!=null) {
            jobList.add(job);
            return true;
        }
        return false;
    }

    public List<Job> getJobList(){
        return new ArrayList<>(jobList);
    }
}
