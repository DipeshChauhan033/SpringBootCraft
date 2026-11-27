package tech.dipesh.portfolio.services;

import java.io.File;
import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import jakarta.transaction.Transactional;
import tech.dipesh.portfolio.dto.ServiceDto;
import tech.dipesh.portfolio.entities.ServiceEntity;
import tech.dipesh.portfolio.repositories.ServiceRepository;

@Service
public class ServicesServiceImpl implements ServicesService{
	
	@Autowired
	private ServiceRepository serviceRepository;
	
	@Autowired
	private ModelMapper modelMapper;
	
	@Override
	@Transactional(rollbackOn = Exception.class)
	public ServiceEntity saveService(String realPath,MultipartFile multipartFile,ServiceDto serviceDto) throws Exception {
		
		ServiceEntity serviceEntity = modelMapper.map(serviceDto, ServiceEntity.class);
		String fileName = UUID.randomUUID().toString()+ LocalDateTime.now().toString().replace(":", "-") + serviceDto.getServiceFile().getOriginalFilename();
		serviceEntity.setFilename(fileName);
		serviceEntity.setDatetime(LocalDateTime.now().toString());
		ServiceEntity saveEntity = serviceRepository.save(serviceEntity);
		
		Path path = Paths.get(realPath, fileName);
		File file = path.toFile();
		
		multipartFile.transferTo(file);
		
		return saveEntity;
	}

	@Override
	public List<ServiceEntity> readServices() {
		// TODO Auto-generated method stub
		return serviceRepository.findAll();
	}

	@Override
	@Transactional(rollbackOn = Exception.class)
	public void deleteService(int id, String filename, String realPath) {
		// TODO Auto-generated method stub
		serviceRepository.deleteById(id);
		
		File file = new File(realPath+File.separator+filename);
		file.delete();
		
	}

	@Override
	public Optional<ServiceEntity> readService(int id) {
		
		return serviceRepository.findById(id);
	}

	@Override
	@Transactional(rollbackOn = Exception.class)
	public ServiceEntity updateService(String realPath, MultipartFile multipartFile, ServiceDto serviceDto, int id,
			String oldFileName) throws Exception {
		
		if(multipartFile!=null && !multipartFile.isEmpty()) {
			//New File
			ServiceEntity serviceEntity = modelMapper.map(serviceDto, ServiceEntity.class);
			serviceEntity.setId(id);
			String fileName = UUID.randomUUID().toString()+ LocalDateTime.now().toString().replace(":", "-") + serviceDto.getServiceFile().getOriginalFilename();
			serviceEntity.setFilename(fileName);
			serviceEntity.setDatetime(LocalDateTime.now().toString());
			ServiceEntity saveEntity = serviceRepository.save(serviceEntity);
			
			
			//OLD File Delete
			
			File deleteFile = new File(realPath+File.separator+oldFileName);
			deleteFile.delete();
			
			//NEW File Uploaded
			Path path = Paths.get(realPath, fileName);
			File file = path.toFile();
			
			multipartFile.transferTo(file);
			return saveEntity;
			
			
		}
		else {
			//Old File
			ServiceEntity serviceEntity = modelMapper.map(serviceDto, ServiceEntity.class);
			serviceEntity.setId(id);
			serviceEntity.setFilename(oldFileName);
			serviceEntity.setDatetime(LocalDateTime.now().toString());
			ServiceEntity saveEntity = serviceRepository.save(serviceEntity);
			
			return saveEntity;
		}
		
	}

	

}
