package com.example.nagoyameshi.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.example.nagoyameshi.entity.Shop;
import com.example.nagoyameshi.repository.CategoryRepository;
import com.example.nagoyameshi.repository.ShopRepository;

import lombok.RequiredArgsConstructor;

/**
 * ホーム画面を管理するコントローラ
 * ユーザーが最初にアクセスするホームページを表示するための処理を担当。
 */
@Controller
@RequiredArgsConstructor
public class HomeController {
	private final ShopRepository shopRepository;
	private final CategoryRepository categoryRepository;

	/**
	 * ホーム画面を表示する
	 */
	@GetMapping("/")
	public String index(Model model) {
		// 最新の10件の店舗データを取得する
		List<Shop> newShops = shopRepository.findTop10ByOrderByCreatedAtDesc();
		model.addAttribute("newShops", newShops);
		// categoryListを設定
		model.addAttribute("categories", categoryRepository.findAll());

		return "index";
	}
}
