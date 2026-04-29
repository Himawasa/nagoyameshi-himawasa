package com.example.nagoyameshi.controller;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeParseException;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort.Direction;
import org.springframework.data.web.PageableDefault;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.nagoyameshi.entity.Reservation;
import com.example.nagoyameshi.entity.Shop;
import com.example.nagoyameshi.entity.User;
import com.example.nagoyameshi.enums.DayOfWeekEnum;
import com.example.nagoyameshi.form.ReservationInputForm;
import com.example.nagoyameshi.form.ReservationRegisterForm;
import com.example.nagoyameshi.repository.ReservationRepository;
import com.example.nagoyameshi.repository.ShopRepository;
import com.example.nagoyameshi.security.UserDetailsImpl;
import com.example.nagoyameshi.service.ReservationService;
import com.example.nagoyameshi.util.NagoyameshiUtils;

import lombok.RequiredArgsConstructor;

/**
 * 予約関連のリクエストを処理するコントローラ
 */
@Controller
@RequiredArgsConstructor
public class ReservationController {
	private final ReservationRepository reservationRepository;
	private final ShopRepository shopRepository;
	private final ReservationService reservationService;

	/**
	 * ユーザーの予約一覧を表示
	 */
	@GetMapping("/reservations")
	public String index(@AuthenticationPrincipal UserDetailsImpl userDetailsImpl,
			@PageableDefault(page = 0, size = 10, sort = "id", direction = Direction.ASC) Pageable pageable,
			Model model) {
		User user = userDetailsImpl.getUser();
		Page<Reservation> reservationPage = reservationRepository.findByUserOrderByCreatedAtDesc(user, pageable);

		model.addAttribute("reservationPage", reservationPage);

		return "reservations/index";
	}

	/**
	 * 予約入力画面の処理
	 */
	@GetMapping("/shops/{id}/reservations/input")
	public String input(@PathVariable(name = "id") Integer id,
			@ModelAttribute @Validated ReservationInputForm reservationInputForm,
			BindingResult bindingResult,
			RedirectAttributes redirectAttributes,
			Model model) {
		// 確認画面にリダイレクト
		redirectAttributes.addFlashAttribute("reservationInputForm", reservationInputForm);

		// 来店日をチェック
		if (!reservationInputForm.getCommingDate().isEmpty()) {
			LocalDate commingDate = null;
			try {
				commingDate = LocalDate.parse(reservationInputForm.getCommingDate(),
						NagoyameshiUtils.COMMING_DATE_FORMATTER);
			} catch (DateTimeParseException e) {
				bindingResult.rejectValue("commingDate", "error_commingDate", "不正な日付形式です。'YYYY-MM-DD'形式で入力してください。");
			}
			// 定休日のバリデーション
			if (commingDate != null && commingDate.getDayOfWeek().getValue() == DayOfWeekEnum
					.fromDisplayName(reservationInputForm.getRegularHoliday())) {
				bindingResult.rejectValue("commingDate", "error_commingDate", "選択された来店日は定休日です。");
			}
		}

		// 来店日時をチェック
		if (!reservationInputForm.getCommingDate().isEmpty() && !reservationInputForm.getCommingTime().isEmpty()) {
			LocalDateTime now = LocalDateTime.now();
			LocalDateTime commingDateTime = null;

			try {
				commingDateTime = LocalDateTime.parse(
						reservationInputForm.getCommingDate() + ' ' + reservationInputForm.getCommingTime(),
						NagoyameshiUtils.COMMING_DATE_TIME_FORMATTER);
			} catch (DateTimeParseException e) {
				bindingResult.rejectValue("commingTime", "error_commingTime",
						"不正な日時形式です。'YYYY-MM-DD HH:mm'形式で入力してください。");
			}
			// 来店時間のバリデーション
			if (commingDateTime != null && now.isAfter(commingDateTime)) {
				bindingResult.rejectValue("commingTime", "error_commingTime", "来店時間が過ぎています。");
			}
		}

		if (bindingResult.hasErrors()) {
			bindingResult.getFieldErrors().forEach(error -> redirectAttributes
					.addFlashAttribute("error_" + error.getField(), error.getDefaultMessage()));
			return "redirect:/shops/{id}";
		}
		return "redirect:/shops/{id}/reservations/confirm";
	}

	/**
	 * 予約確認画面の処理
	 */
	@GetMapping("/shops/{id}/reservations/confirm")
	public String confirm(@PathVariable(name = "id") Integer id,
			@ModelAttribute ReservationInputForm reservationInputForm,
			@AuthenticationPrincipal UserDetailsImpl userDetailsImpl,
			Model model) {
		Shop shop = shopRepository.getReferenceById(id);
		User user = userDetailsImpl.getUser();

		// 来店日時を取得
		LocalDateTime reservationDate = LocalDateTime.parse(
				reservationInputForm.getCommingDate() + ' ' + reservationInputForm.getCommingTime(),
				NagoyameshiUtils.COMMING_DATE_TIME_FORMATTER);

		// 料金を計算
		Integer price = shop.getPrice();
		Integer amount = reservationService.calculateAmount(reservationInputForm.getNumberOfPeople(), price);

		// 予約登録フォームを作成
		ReservationRegisterForm reservationRegisterForm = new ReservationRegisterForm(shop.getId(), user.getId(),
				reservationDate.format(NagoyameshiUtils.COMMING_DATE_TIME_FORMATTER),
				reservationInputForm.getNumberOfPeople(), amount);

		// ビューにデータを渡す
		model.addAttribute("shop", shop);
		model.addAttribute("reservationRegisterForm", reservationRegisterForm);

		return "reservations/confirm";
	}

	/**
	 * 予約を確定する（Stripe不要・直接DB保存）
	 */
	@PostMapping("/shops/{id}/reservations/create")
	public String create(@PathVariable(name = "id") Integer id,
			@ModelAttribute ReservationRegisterForm reservationRegisterForm,
			RedirectAttributes redirectAttributes) {
		// 直接DBに予約を作成
		reservationService.createDirect(reservationRegisterForm);

		return "redirect:/reservations?reserved";
	}

	/**
	 * 予約をキャンセル（DB削除のみ、Stripe返金なし）
	 */
	@PostMapping("/reservation/cancel/{id}")
	public String cancel(@PathVariable(name = "id") Integer id) {
		var reservation = reservationRepository.findById(id).orElse(null);

		if (reservation == null) {
			return "redirect:/reservations?error";
		}

		// DBから予約を削除する
		reservationRepository.deleteById(id);

		return "redirect:/reservations?cancel";
	}
}
