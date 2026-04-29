package com.example.nagoyameshi.service;

import java.time.LocalDateTime;
import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.example.nagoyameshi.entity.Reservation;
import com.example.nagoyameshi.entity.Shop;
import com.example.nagoyameshi.entity.User;
import com.example.nagoyameshi.form.ReservationRegisterForm;
import com.example.nagoyameshi.repository.ReservationRepository;
import com.example.nagoyameshi.repository.ShopRepository;
import com.example.nagoyameshi.repository.UserRepository;
import com.example.nagoyameshi.util.NagoyameshiUtils;

import lombok.RequiredArgsConstructor;

/**
 * 予約に関する処理を行うサービスクラス。
 */
@Service
@RequiredArgsConstructor
public class ReservationService {
	private final ReservationRepository reservationRepository;
	private final ShopRepository shopRepository;
	private final UserRepository userRepository;

	/**
	 * 支払い情報を基に予約データを作成して保存するメソッド（レガシー）。
	 */
	@Transactional
	public void create(Map<String, String> paymentIntentObject) {
		Reservation reservation = new Reservation();

		Integer shopId = Integer.valueOf(paymentIntentObject.get("shopId"));
		Integer userId = Integer.valueOf(paymentIntentObject.get("userId"));

		Shop shop = shopRepository.getReferenceById(shopId);
		User user = userRepository.getReferenceById(userId);

		LocalDateTime reservationDate = LocalDateTime.parse(paymentIntentObject.get("reservationDate"),
				NagoyameshiUtils.COMMING_DATE_TIME_FORMATTER);
		Integer numberOfPeople = Integer.valueOf(paymentIntentObject.get("numberOfPeople"));
		Integer amount = Integer.valueOf(paymentIntentObject.get("amount"));
		String paymentId = paymentIntentObject.getOrDefault("paymentId", "DEMO");

		reservation.setShop(shop);
		reservation.setUser(user);
		reservation.setPaymentId(paymentId);
		reservation.setNumberOfPeople(numberOfPeople);
		reservation.setReservationDate(reservationDate);
		reservation.setAmount(amount);

		reservationRepository.save(reservation);
	}

	/**
	 * フォームから直接予約を作成する（Stripe不要）。
	 */
	@Transactional
	public void createDirect(ReservationRegisterForm form) {
		Reservation reservation = new Reservation();

		Shop shop = shopRepository.getReferenceById(form.getShopId());
		User user = userRepository.getReferenceById(form.getUserId());

		LocalDateTime reservationDate = LocalDateTime.parse(form.getReservationDate(),
				NagoyameshiUtils.COMMING_DATE_TIME_FORMATTER);

		reservation.setShop(shop);
		reservation.setUser(user);
		reservation.setPaymentId("DEMO");
		reservation.setNumberOfPeople(form.getNumberOfPeople());
		reservation.setReservationDate(reservationDate);
		reservation.setAmount(form.getAmount());

		reservationRepository.save(reservation);
	}

	/**
	 * 料金を計算するメソッド。
	 */
	public Integer calculateAmount(Integer numberOfCount, Integer price) {
		return price * (int) numberOfCount;
	}
}
