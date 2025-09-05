package thanh.service.impl;

import thanh.dao.CategoryDao;
import thanh.dao.impl.CategoryDaoImpl;
import thanh.model.Category;
import thanh.service.CategoryService;
import thanh.util.Constant;

import java.io.File;
import java.util.List;

public class CategoryServiceImpl implements CategoryService {
	private CategoryDao categoryDao = new CategoryDaoImpl();

	@Override
	public void insert(Category category) {
		categoryDao.insert(category);
	}

	@Override
	public void edit(Category newCategory) {
		Category oldCategory = categoryDao.get(newCategory.getId());
		oldCategory.setName(newCategory.getName());
		if (newCategory.getIcon() != null && !newCategory.getIcon().isEmpty()) {
			String oldFileName = oldCategory.getIcon();
			if (oldFileName != null) {
				File oldFile = new File(Constant.DIR + "/" + oldFileName);
				if (oldFile.exists()) {
					oldFile.delete();
				}
			}
			oldCategory.setIcon(newCategory.getIcon());
		}
		categoryDao.edit(oldCategory);
	}

	@Override
	public void delete(int id) {
		Category category = categoryDao.get(id);
		if (category != null && category.getIcon() != null) {
			File file = new File(Constant.DIR + "/" + category.getIcon());
			if (file.exists()) {
				file.delete();
			}
		}
		categoryDao.delete(id);
	}

	@Override
	public Category get(int id) {
		return categoryDao.get(id);
	}

	@Override
	public Category get(String name) {
		return categoryDao.get(name);
	}

	@Override
	public List<Category> getAll() {
		return categoryDao.getAll();
	}

	@Override
	public List<Category> search(String keyword) {
		return categoryDao.search(keyword);
	}
}