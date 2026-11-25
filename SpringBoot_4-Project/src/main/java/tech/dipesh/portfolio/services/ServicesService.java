package tech.dipesh.portfolio.services;

import java.util.List;

import org.springframework.web.multipart.MultipartFile;

import tech.dipesh.portfolio.dto.ServiceDto;
import tech.dipesh.portfolio.entities.ServiceEntity;

public interface ServicesService {
	ServiceEntity saveService(String realPAth, MultipartFile multipartFile,ServiceDto serviceDto) throws Exception;
	
	List<ServiceEntity> readServices();
	
	void deleteService(int id,String filename, String realPath);
}
