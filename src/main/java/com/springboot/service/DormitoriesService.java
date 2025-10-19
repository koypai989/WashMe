package com.springboot.service;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import com.springboot.model.Dormitories;
import com.springboot.repository.DormitoriesRepository;
@Service
public class DormitoriesService {
    
    @Autowired
    private DormitoriesRepository dormitoriesRepository;
    
	public List<Dormitories> getAllDorms() {
        return dormitoriesRepository.findAll();
	}
    
    public boolean addDorm(String name, String address, MultipartFile imgFile,
                       String managerName, String contactNumber) {
        Dormitories dorm = new Dormitories();
        try {
            dorm.setDormName(name);
            dorm.setAddress(address);
            dorm.setManagerName(managerName);
            dorm.setContactNumber(contactNumber);

            if (imgFile != null && !imgFile.isEmpty()) {
                String uploadDir = "C:/Users/koypa/eclipse-workspace/FinalProject/src/main/webapp/assets/dorm";
                Path uploadPath = Paths.get(uploadDir).toAbsolutePath().normalize();
                Files.createDirectories(uploadPath);

                String fileName = imgFile.getOriginalFilename();
                Path target = uploadPath.resolve(fileName);

                try (var in = imgFile.getInputStream()) {
                    Files.copy(in, target, StandardCopyOption.REPLACE_EXISTING);
                }

                dorm.setImgName(fileName);
                System.out.println("Saved to: " + target);
            } else {
                System.out.println("No file uploaded");
            }

            dormitoriesRepository.save(dorm);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }

    }
    
    public boolean deleteDorm(int id) {
        try {
            Optional<Dormitories> opt = dormitoriesRepository.findByDormId(id);
            if (opt.isEmpty())
                return false;

            Dormitories d = opt.get();
            if (d.getImgName() != null && !d.getImgName().isBlank()) {
                File f = new File("C:/Users/koypa/eclipse-workspace/FinalProject/src/main/webapp/assets/dorm/", d.getImgName());
                if (f.exists())
                    try {
                        f.delete();
                    } catch (Exception ignore) {
                    }
            }

            dormitoriesRepository.deleteById(id);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateDorm(Integer id, String name, String address, MultipartFile imgFile,
            String managerName, String contactNumber) {
        try {
            Dormitories dorm = dormitoriesRepository.findByDormId(id).orElseThrow();
            if (dorm == null)
                return false;

            dorm.setDormName(name); 
            dorm.setAddress(address);
            dorm.setManagerName(managerName);
            dorm.setContactNumber(contactNumber);

            if (imgFile != null && !imgFile.isEmpty()) {
                File dir = new File("C:/Users/koypa/eclipse-workspace/FinalProject/src/main/webapp/assets/dorm/");
                if (!dir.exists())
                    dir.mkdirs();

                String fileName = imgFile.getOriginalFilename();
                java.nio.file.Path target = java.nio.file.Paths.get(
                        "C:/Users/koypa/eclipse-workspace/FinalProject/src/main/webapp/assets/dorm/", fileName);
                try (var in = imgFile.getInputStream()) {
                    java.nio.file.Files.copy(in, target, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
                }
                dorm.setImgName(fileName);
            }
            dormitoriesRepository.save(dorm);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public Dormitories getDormById(Integer id) {
        try {
            return dormitoriesRepository.findByDormId(id).orElse(null);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
