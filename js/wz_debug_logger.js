/**
 * ============================================================================
 * @file        js/wz_debug_logger.js
 * @project     WORDZILLA (Web Component - Đồ Án Cơ Sở)
 * @module      WordzillaDebugLogger
 * @docstring   - Mục đích: Ghi nhật ký diễn biến ván chơi ở mức độ 7/10 (đầy đủ
 *                các mốc quan trọng để debug & báo cáo, không spam mỗi khung hình).
 *              - Đầu ra 1: In trực tiếp ra DevTools Console theo nhóm màu rõ ràng.
 *              - Đầu ra 2: Đẩy toàn bộ log ván chơi sang PHP để lưu thành file
 *                nháp logs/wz_debug_YYYY-MM-DD.txt (dễ xóa, không đụng MySQL).
 * ============================================================================
 */

export class WordzillaDebugLogger {
  constructor() {
    this.sessionEvents = [];
    this.matchStartTime = 0;
  }

  /**
   * @docstring Khởi tạo phiên log mới mỗi khi bấm CHƠI hoặc CHƠI LẠI
   */
  startSession({ playerName, difficulty, poolSize }) {
    this.sessionEvents = [];
    this.matchStartTime = performance.now();
    this.record('MATCH_START', `Người chơi "${playerName}" | Độ khó: ${difficulty} | Kho từ: ${poolSize} từ`);
  }

  /**
   * @docstring Ghi nhận 1 sự kiện quan trọng trong trận và in ra Console
   * @param {string} tag - Nhãn sự kiện (WORD_OK, LIFE_LOST, SPEED_UP, PAUSE, DB_SAVE, ERROR...)
   * @param {string} detail - Chi tiết diễn biến
   */
  record(tag, detail) {
    const elapsedSec = this.matchStartTime
      ? ((performance.now() - this.matchStartTime) / 1000).toFixed(2)
      : '0.00';

    const entry = {
      time: `${elapsedSec}s`,
      tag,
      detail
    };

    this.sessionEvents.push(entry);

    const colorMap = {
      MATCH_START: 'color: #2ecc71; font-weight: bold;',
      WORD_OK:     'color: #3498db;',
      LIFE_LOST:   'color: #e67e22; font-weight: bold;',
      SPEED_UP:    'color: #9b59b6; font-weight: bold;',
      DB_SAVE:     'color: #1abc9c; font-weight: bold;',
      ERROR:       'color: #e74c3c; font-weight: bold;'
    };

    console.log(
      `%c[WZ-LOG +${entry.time}] [${tag}]%c ${detail}`,
      colorMap[tag] || 'color: #95a5a6;',
      'color: inherit;'
    );
  }

  /**
   * @docstring Xuất bảng tổng kết ra Console (console.table) khi kết thúc/thoát ván
   *            và trả về chuỗi tóm tắt để gửi sang PHP ghi vào file logs/*.txt
   */
  flushSummary({ playerName, difficulty, score, wordsSolved, playStatus }) {
    this.record('MATCH_END', `Trạng thái: ${playStatus} | Điểm: ${score ?? 'NULL'} | Đúng: ${wordsSolved} từ`);

    console.groupCollapsed(
      `%c[WORDZILLA SUMMARY] ${playerName} (${difficulty}) -> ${playStatus.toUpperCase()} | Điểm: ${score ?? 'NULL'}`,
      'color: #f1c40f; font-weight: bold;'
    );
    console.table(this.sessionEvents);
    console.groupEnd();

    return this.sessionEvents.map((e) => `[+${e.time}] [${e.tag}] ${e.detail}`).join('\n');
  }
}