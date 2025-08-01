// guest_payment_page.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GuestPaymentPage extends StatelessWidget {
  final String reservationId; // 🔑 URL에서 받아올 예약 ID

  const GuestPaymentPage({super.key, required this.reservationId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance
          .collection('reservations')
          .doc(reservationId)
          .get(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(body: Center(child: Text('예약 정보를 찾을 수 없습니다.')));
        }

        final data = snapshot.data!.data() as Map<String, dynamic>?;

        if (data == null) {
          return const Scaffold(body: Center(child: Text("예약 정보를 찾을 수 없습니다.")));
        }

        final date = data['date'] ?? '';
        final name = data['name'] ?? '';
        final phone = data['phone'] ?? '';
        final price = data['price'] ?? '';
        final menu = data['menu'] ?? '';

        return Scaffold(
          backgroundColor: const Color(0xFF122375),
          appBar: AppBar(
            automaticallyImplyLeading: false,
            toolbarHeight: 50,
            title: const Text("PreServe",
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            backgroundColor: const Color(0xFF122375),
            elevation: 0,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                Text(
                  "$date\n고객님의 예약 정보입니다.",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.6,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "메가MGC커피(대전 도마점)",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Colors.white, width: 0.5),
                      bottom: BorderSide(color: Colors.white, width: 0.5),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _infoRow("예약 일시", date),
                      _infoRow("예약자", name),
                      _infoRow("전화번호", phone),
                      _infoRow("상품금액", "$price원"),
                      _infoRow("결제금액", "$price원"),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // ex: 외부 결제 모듈 연동 가능
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF122375),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("결제수단 추가"),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("결제를 진행하기 전에 아래 내용을 확인해 주세요.",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 12),
                      Text("1. 본 예약은 예약금 선결제가 포함되어, 결제 완료 시 예약이 확정됩니다."),
                      SizedBox(height: 6),
                      Text("2. 예약 취소는 방문 24시간 전까지 가능하며, 이 경우 전액 환불됩니다."),
                      SizedBox(height: 6),
                      Text("3. 당일 취소 또는 미방문 시 예약금은 환불되지 않습니다."),
                      SizedBox(height: 6),
                      Text("4. 고객님의 전화번호, 예약 정보는 예약 및 결제 확인을 위한 목적으로만 사용됩니다."),
                      SizedBox(height: 16),
                      Text("✅ 위 내용을 모두 확인하였으며, 예약에 동의합니다."),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // 실제 결제 로직 또는 결제 완료 처리
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF122375),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text("결제하기"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white)),
          Text(value,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
