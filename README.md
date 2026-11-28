================================================================================
WORDZILLA - WEB COMPONENT TRÒ CHƠI LUYỆN PHẢN XẠ TỪ VỰNG TIẾNG ANH
Phiên bản phát hành: v4.1.1220 (RTM / FRV - Release to Manufacturing)
Hạng mục: Đồ Án Cơ Sở - Kiến Trúc Web Component, PHP 8.3 & MySQL 8.0
================================================================================

THÔNG BÁO BẮT BUỘC DÀNH CHO NHÀ PHÁT TRIỂN VÀ NGƯỜI KIỂM THỬ (DEVELOPER DISCLAIMER)

Phiên bản WordZilla v4.1.1220 hiện đang được phát hành dưới dạng bản dựng trình diễn cục bộ (Local Demo / Academic Prototype) phục vụ mục đích nghiên cứu, học tập và nghiệm thu Đồ Án Cơ Sở trên trường đại học, chưa được triển khai công khai hóa hoàn toàn trên máy chủ đám mây công cộng (Public Cloud Hosting). Vì vậy, toàn bộ luồng xử lý phía máy chủ (PHP Backend) và hệ thống lưu trữ lịch sử phiên chơi (MySQL Database) đều vận hành trực tiếp trên hạ tầng máy trạm của người dùng.

Trước khi mở giao diện trò chơi trên trình duyệt, người vận hành bắt buộc phải khởi động sẵn một trong hai môi trường dịch vụ nền thông qua bộ công cụ điều phối START_WORDZILLA.bat đặt tại thư mục gốc của dự án:
1. Môi trường Docker Container (Khuyên dùng - Cổng Web 8080, Cổng MySQL 3307): Khởi động Docker Desktop và kích hoạt cụm container wz-web cùng wz-db. Truy cập trò chơi tại địa chỉ http://localhost:8080/wordzilla_main.html và kết nối MySQL Workbench qua cổng 127.0.0.1:3307.
2. Môi trường Laragon Local (Cổng Web 80, Cổng MySQL 3306): Khởi động Laragon và bật toàn bộ dịch vụ Apache cùng MySQL. Truy cập trò chơi tại địa chỉ http://localhost/wordzilla_cpnt_game/wordzilla_main.html và quản lý dữ liệu qua cổng 127.0.0.1:3306.

Nếu trình duyệt mở trực tiếp tệp HTML mà không bật một trong hai dịch vụ nền nêu trên, phần giao diện và động cơ vật lý phía trình duyệt vẫn hoạt động bình thường nhưng tính năng lưu điểm số vào cơ sở dữ liệu cùng bộ ghi nhật ký chẩn đoán phía máy chủ sẽ không thể thực thi. Trong định hướng phát triển tiếp theo, nhóm tác giả kỳ vọng sẽ hoàn thiện lớp xác thực tài khoản người dùng, tối ưu bảo mật API và đưa WordZilla lên máy chủ công khai để cộng đồng sinh viên có thể truy cập luyện tập trực tuyến mọi lúc, mọi nơi.


================================================================================
PHẦN 1: HƯỚNG DẪN CHƠI CHI TIẾT DÀNH CHO NGƯỜI DÙNG (PLAYER USER MANUAL)
================================================================================

1.1. Tổng quan mục tiêu trò chơi
WordZilla là trò chơi giải đố từ vựng tiếng Anh kết hợp phản xạ gõ phím nhanh trong bối cảnh đồng cỏ thiên nhiên sinh động. Nhiệm vụ của người chơi là quan sát các tấm thẻ gỗ mang gợi ý nghĩa tiếng Việt đang rơi dần từ bầu trời xuống mặt đất, suy luận ra từ vựng tiếng Anh tương ứng và nhập chính xác từ đó vào khung chat trước khi thẻ gỗ chạm tới vạch giới hạn nguy hiểm nằm phía trên dải đất. Càng giải mã nhanh, liên tục và chính xác các từ vựng có độ dài lớn, người chơi càng kích hoạt được hệ số nhân điểm chuỗi (Combo) cao và chinh phục thứ hạng cao trên bảng thành tích.

1.2. Các bước bắt đầu ván chơi tại sảnh chính
Khi mở ứng dụng, người chơi sẽ bước vào màn hình sảnh chính với khung cửa sổ gỗ Sky Steel nằm tại trung tâm màn hình. Tại đây, người chơi thực hiện tuần tự ba thao tác cơ bản:
- Bước 1 - Nhập tên hiển thị: Gõ tên hoặc biệt danh của bạn vào ô nhập liệu trung tâm (giới hạn tối đa 25 ký tự). Hệ thống yêu cầu bắt buộc phải có tên người chơi để ghi nhận lịch sử đấu; nếu để trống và bấm nút bắt đầu, hộp thoại nhắc nhở sẽ rung lắc kèm âm báo lỗi để thông báo.
- Bước 2 - Lựa chọn cấp độ thử thách: Chọn một trong ba nút mức độ nằm phía trên ô nhập tên gồm Dễ, Trung bình hoặc Khó. Mức Dễ sử dụng kho từ vựng cơ bản thuộc nhóm trình độ A1 đến B1 với tốc độ rơi chậm rãi và tối đa 3 thẻ xuất hiện cùng lúc. Mức Trung bình mở rộng phạm vi từ vựng lên trình độ B2 với tốc độ rơi tăng lên đáng kể. Mức Khó mở khóa toàn bộ kho từ vựng chuyên sâu tới trình độ C2, cho phép tối đa 4 thẻ rơi đồng thời với vận tốc cao ngay từ những giây đầu tiên.
- Bước 3 - Tham khảo cẩm nang hoặc vào trận: Nếu lần đầu trải nghiệm, người chơi có thể bấm vào biểu tượng quyển sách ở góc trên bên trái cửa sổ gỗ để mở sách hướng dẫn 2 trang minh họa chi tiết luật chơi. Khi đã sẵn sàng, bấm nút CHƠI hoặc nhấn phím Enter trên bàn phím để cửa sổ gỗ mở rộng toàn màn hình và bắt đầu ván đấu.

1.3. Quy tắc gõ từ, gợi ý chữ cái và phá hủy thẻ gỗ
Ngay khi trận đấu bắt đầu, các tấm thẻ gỗ lần lượt thả rơi theo 3 làn thẳng đứng từ đỉnh sân chơi. Trên mỗi thẻ hiển thị nghĩa tiếng Việt của từ cần tìm kèm theo một dải gợi ý chữ cái nằm ở nắp trên của thẻ.
- Gõ đáp án không cần bấm Enter: Người chơi chỉ cần gõ trực tiếp các chữ cái tiếng Anh vào ô nhập liệu ở đáy màn hình. Ngay khi chuỗi ký tự bạn vừa gõ trùng khớp hoàn toàn với đáp án của một thẻ đang rơi, hệ thống lập tức kích hoạt hiệu ứng nổ tung thẻ gỗ thành 6 mảnh vụn bay theo quỹ đạo trọng lực, phát âm thanh chiến thắng và cộng điểm ngay lập tức mà không cần nhấn phím Enter.
- Cơ chế hỗ trợ gợi ý chữ cái thông minh: Trong quá trình bạn gõ từng phím, nếu chuỗi ký tự đang nhập trùng khớp với phần đầu (tiền tố) của một từ đang rơi trên màn hình, nắp thẻ gỗ tương ứng sẽ tự động lật mở dần các chữ cái tiếp theo để hỗ trợ bạn nhận diện từ nhanh hơn.
- Xử lý linh hoạt từ ghép và khoảng trắng: Đối với các cụm từ ghép có dấu gạch ngang hoặc khoảng trắng như last-minute hoặc ice cream, người chơi có thể gõ đầy đủ ký tự hoặc gõ liền mạch không dấu cách (ví dụ lastminute hoặc icecream) thì hệ thống vẫn nhận diện chính xác và phá hủy thẻ như bình thường. Trong trường hợp trên màn hình có hai thẻ trùng nghĩa nhau, hệ thống luôn ưu tiên tiêu diệt thẻ đang nằm ở vị trí thấp nhất gần vạch nguy hiểm trước để giải nguy cho người chơi.

1.4. Hệ thống tính điểm, chuỗi Combo và tăng tốc độ động
- Công thức tính điểm cơ bản: Điểm số của mỗi từ được tính tỷ lệ thuận với độ dài của từ vựng theo công thức gốc là 20 nhân với số chữ cái trừ đi 1. Từ càng dài thì lượng điểm gốc nhận được càng lớn.
- Vòng tròn tích lũy Combo 5 bậc: Ở góc trên bên trái sân chơi có một vòng tròn hiển thị cấp độ Combo hiện tại được bao quanh bởi thanh tiến trình màu xanh lá chạy ngược chiều kim đồng hồ. Mỗi khi bạn phá hủy thành công một thẻ gỗ trước khi thanh tiến trình xanh lá cạn hết thời gian, cấp độ Combo sẽ tăng thêm một bậc và làm đầy lại thanh thời gian. Hệ số nhân điểm ẩn sẽ tăng dần qua 5 mốc gồm 1.0x, 1.2x, 1.5x, 1.8x và tối đa 2.0x, sau đó làm tròn lên hàng chục và hiển thị con số điểm thực nhận bay nổi ngay tại vị trí thẻ vừa vỡ. Nếu để thanh thời gian cạn về không, chuỗi Combo sẽ đặt lại từ đầu.
- Cơ chế leo thang tốc độ động: Để thử thách khả năng phản xạ bền bỉ, cứ sau mỗi mốc 12 từ vựng được giải đúng trong cùng một ván đấu, tốc độ rơi của toàn bộ thẻ trên sân chơi sẽ tự động tăng thêm 5 phần trăm so với tốc độ khởi điểm của mức độ đó.

1.5. Hệ thống sinh mệnh, tạm dừng và kết thúc ván chơi
- Thanh sinh mệnh 3 bông hoa đỏ: Nằm ngay phía dưới bảng điểm là biểu tượng 3 bông hoa màu đỏ đại diện cho 3 cơ hội sai sót của người chơi. Nếu bạn không kịp giải một từ vựng và để thẻ gỗ rơi chạm qua vạch biên nguy hiểm nằm cách đáy màn hình 140 pixel, thẻ gỗ đó sẽ tự vỡ vụn, bông hoa đỏ ngoài cùng bên phải sẽ nhấp nháy cảnh báo qua 7 nhịp chuyển màu đỏ và xám trước khi tắt hẳn, đồng thời chuỗi Combo bị ngắt quãng.
- Điều khiển âm thanh và tạm dừng trận đấu: Người chơi có thể bật hoặc tắt độc lập nhạc nền (nút Music) và hiệu ứng âm thanh tương tác (nút Sound) ở góc trên bên phải màn hình bất cứ lúc nào. Khi có việc bận đột xuất, bấm nút tạm dừng ở góc dưới bên phải hoặc sử dụng tổ hợp phím tắt Alt + P để đóng băng toàn bộ chuyển động rơi của thẻ gỗ, thời gian đếm ngược Combo và ô nhập liệu; nhấn lại lần nữa để tiếp tục.
- Thoát giữa chừng và màn hình Game Over: Nếu bấm nút thoát ở góc dưới bên trái trong lúc đang chơi, một hộp thoại xác nhận sẽ bật lên để tránh thao tác bấm nhầm; nếu xác nhận thoát, phiên chơi sẽ được lưu vào hệ thống dưới trạng thái thoát ngang và không tính điểm xếp hạng. Ngược lại, khi cả 3 bông hoa đỏ đều chuyển sang màu xám, màn hình tổng kết Game Over sẽ thả rơi từ trên xuống, công bố tổng số từ giải đúng và tổng điểm đạt được, cho phép người chơi chọn Chơi lại ngay lập tức hoặc Thoát về sảnh chính.


================================================================================
PHẦN 2: KIẾN TRÚC TỔNG THỂ VÀ HƯỚNG DẪN VẬN HÀNH DÀNH CHO DEVELOPER
================================================================================

2.1. Triết lý thiết kế kiến trúc Web Component độc lập
WordZilla được xây dựng theo mô hình Web Component đóng gói hoàn chỉnh trong một vùng chứa gốc duy nhất mang lớp định danh .wz-stage. Toàn bộ hệ thống định kiểu CSS đều sử dụng tiền tố .wz- và định vị theo hệ tọa độ tương đối bên trong khung sân chơi thay vì phụ thuộc vào khung nhìn toàn trang. Nhờ kiến trúc cô lập này, nhà phát triển có thể nhúng trực tiếp khối mã HTML của WordZilla vào bất kỳ khu vực nội dung chính (Main Content Workspace) nào bên cạnh thanh điều hướng Sidebar của một hệ thống website quản lý học tập lớn hơn mà không xảy ra xung đột giao diện hay sai lệch tọa độ vật lý.

Hệ thống được phân tách rõ ràng thành bốn tầng chức năng:
- Tầng trình diễn và định kiểu (Presentation Layer): Gồm tệp wordzilla_main.html kết hợp cùng ba bảng định kiểu chuyên biệt wz_bg.css, wz_ui.css và wz_instruction.css.
- Tầng động cơ vật lý và điều phối nghiệp vụ (Client Engine & Controller Layer): Gồm 8 tệp JavaScript thuần (Vanilla ES6+) chia theo từng trách nhiệm đơn lẻ gồm wz_bg_physics.js, wz_slides.js, wz_word_drop.js, wz_dictionary.js, wz_combo.js, wz_instruction_book.js, wz_debug_logger.js và nhạc trưởng trung tâm wz_main.js.
- Tầng giao tiếp dịch vụ và lưu trữ (Backend API & Persistence Layer): Gồm điểm cuối xử lý dữ liệu api/wz_score_api.php, hệ thống tệp nhật ký chẩn đoán trong thư mục logs/ và cơ sở dữ liệu quan hệ MySQL 8.0 được khởi tạo từ kịch bản sql/wz_sql_TableInitiation.sql.
- Tầng đóng gói hạ tầng đa môi trường (Infrastructure & DevOps Layer): Gồm Dockerfile, docker-compose.yml và kịch bản tự động hóa START_WORDZILLA.bat.

2.2. Giải thích chi tiết cơ chế vận hành từng tệp và module trong dự án

2.2.1. Tệp wordzilla_main.html (Khung xương DOM 3 tầng không gian)
Tệp HTML chính tổ chức toàn bộ giao diện thành ba lớp xếp chồng theo trục Z bên trong thẻ bao .wz-stage:
- Lớp nền bầu trời (.wz-sky-layer): Chứa mặt trời phát tia sáng xoay tròn (.wz-lens-rays), năm cụm mây trôi tự do và ba dải luồng gió chuyển động ngang.
- Lớp đồng cỏ (.wz-grassland-layer): Chứa hai ngọn đồi cỏ xếp lớp, cây táo bốn tán lá cố định bốn quả táo theo tỷ lệ chuẩn, bốn bông hoa năm cánh màu sắc khác nhau và dải đất đáy sân chơi.
- Lớp giao diện điều khiển (.wz-ui-layer): Chứa khu vực thả thẻ từ vựng #wz-playfield, vạch giới hạn đỏ cách đáy 140px, bảng điểm, thanh 3 mạng hoa, vòng tròn Combo, khung nhập từ vựng, cụm nút điều khiển âm thanh/tạm dừng/thoát, cửa sổ sảnh chính Slide 1, sách hướng dẫn 2 trang và màn hình tổng kết Game Over.

2.2.2. Bộ ba tệp định kiểu wz_bg.css, wz_ui.css, wz_instruction.css và module wz_bg_physics.js
- wz_bg.css: Quản lý toàn bộ họa tiết thiên nhiên, hiệu ứng chuyển động mây trời, độ sâu bóng đổ và hệ thống biến CSS cho màu sắc đồng cỏ.
- wz_ui.css: Định hình hệ thống giao diện người dùng (HUD), hiệu ứng thẻ gỗ rơi, hiệu ứng mảnh vỡ gỗ, bong bóng hội thoại cảnh báo kiểu truyện tranh, bảng tổng kết Game Over thả rơi theo gia tốc và các trạng thái đóng băng màn hình.
- wz_instruction.css: Tách riêng toàn bộ quy tắc bố cục của quyển sách hướng dẫn mở 2 trang đối xứng (wz-book-spread) với đường phân trang nét đứt màu nâu đất ở giữa.
- wz_bg_physics.js: Cung cấp hàm khởi tạo initFloraWindPhysics sử dụng vòng lặp hoạt ảnh để tạo dao động điều hòa nhẹ nhàng cho cây táo và các bông hoa trên đồng cỏ với biên độ 4 độ và chu kỳ 4 giây, giúp cảnh quan có chiều sâu tự nhiên mà không gây rối mắt khi người chơi tập trung đọc chữ.

2.2.3. Module wz_slides.js (Lớp WordzillaSlideManager - Quản lý sảnh chính và chuyển cảnh)
Module này điều khiển toàn bộ vòng đời của màn hình chờ Slide 1 thông qua tấm màn che Sky Steel có khoét lỗ cửa sổ gỗ ở chính giữa:
- Xác thực đầu vào người chơi: Quản lý trạng thái chọn mức độ (easy, medium, hard) và kiểm tra tính hợp lệ của ô nhập tên #wz-player-name. Khi người dùng bỏ trống tên, hàm showNameError kích hoạt bong bóng nhắc nhở, ép trình duyệt tính toán lại bố cục (void offsetWidth) để lặp lại hoạt ảnh rung lắc khung nhập liệu và phát âm báo lỗi wz_error_sound.wav với thao tác đặt lại thời gian phát về 0 giây nhằm tránh mất tiếng khi người dùng bấm liên tục.
- Hiệu ứng chuyển cảnh khép kín 2 chiều: Khi bấm bắt đầu, hàm playStartTransition làm mờ dần biểu mẫu và logo sau 260ms, sau đó mở rộng lỗ cửa sổ gỗ ra bốn phía tới mốc 980ms mới kích hoạt callback onGameStart để thả thẻ từ vựng. Ở chiều ngược lại khi thoát từ trận đấu về sảnh, hàm playReturnToSlide1Transition thu nhỏ khung lỗ gỗ từ toàn màn hình về kích thước chuẩn trong 700ms rồi mới cho biểu mẫu đăng nhập hiện dần lên trong 0.6 giây.

2.2.4. Module wz_word_drop.js (Lớp WordzillaDropEngine - Động cơ vật lý rơi thẻ 60FPS)
Đây là lõi xử lý chuyển động quan trọng nhất của trò chơi, vận hành độc lập hoàn toàn với logic kiểm tra từ vựng:
- Vòng lặp thời gian thực chuẩn xác: Sử dụng requestAnimationFrame kết hợp tính toán khoảng thời gian giữa hai khung hình (delta-time dt) có giới hạn trần 0.05 giây để chống hiện tượng thẻ nhảy vọt vị trí khi người dùng chuyển tab trình duyệt. Toàn bộ vị trí thẻ được cập nhật qua thuộc tính CSS transform: translate3d() nhằm tận dụng tăng tốc phần cứng GPU.
- Thuật toán chia làn và khóa khoảng cách băng truyền: Để tránh các thẻ rơi chồng chéo che khuất chữ của nhau, engine chia chiều ngang sân chơi thành 3 làn cố định và luân phiên phân bổ thẻ mới theo phép toán đồng dư. Trước khi thả thẻ tiếp theo, engine đo trực tiếp khoảng cách dọc từ đỉnh thẻ trước đó tới đáy thẻ chuẩn bị thả, bảo đảm luôn duy trì khe hở an toàn tối thiểu 32px. Ngoài ra, cơ chế Chain-Reaction Feed tự động rút ngắn bộ đếm thời gian thả thẻ xuống mức 0.12s - 0.45s ngay sau khi người chơi vừa phá hủy một thẻ để duy trì nhịp độ liên tục.
- Mô phỏng vật lý mảnh vỡ và chế độ tự ngủ đông: Khi một thẻ bị tiêu diệt hoặc rơi qua vạch giới hạn 140px, hàm shatterCard sinh ra 6 mảnh vỡ gỗ (3 mảnh nâu đậm kích thước 50x50px và 3 mảnh dát gỗ kích thước 32x32px). Các mảnh vỡ này chuyển động theo phương trình ném xiên với vận tốc ngang ngẫu nhiên, lực nảy hướng lên và gia tốc trọng trường g = 1150 px/s² kết hợp góc xoay liên tục. Khi trận đấu kết thúc và mảnh vỡ cuối cùng rơi khuất khỏi màn hình, engine tự động ngắt vòng lặp requestAnimationFrame để đưa mức tiêu thụ CPU về 0 phần trăm.

2.2.5. Module wz_dictionary.js (Kho dữ liệu từ vựng chuẩn CEFR và hàm chuẩn hóa)
- Chứa mảng dữ liệu từ vựng song ngữ Anh - Việt được phân loại theo sáu bậc của Khung tham chiếu ngôn ngữ chung châu Âu (A1, A2, B1, B2, C1, C2).
- Cung cấp hai hàm tiện ích thuần túy là normalizeAlphaWord (loại bỏ toàn bộ ký tự đặc biệt, dấu gạch nối, khoảng trắng và đưa về chữ thường để đối chiếu đáp án linh hoạt) và formatWordHint (định dạng chuỗi ký tự gợi ý hiển thị trên nắp thẻ gỗ).

2.2.6. Module wz_combo.js (Lớp WordzillaComboController - Quản lý chuỗi Combo SVG)
- Điều khiển huy hiệu vòng tròn Combo kích thước 70x70px tích hợp đồ họa vector SVG có bán kính đường tròn 33px (chu vi tương ứng 207.345px).
- Engine sử dụng thuộc tính stroke-dashoffset của thẻ hình tròn SVG để tạo hiệu ứng thanh tiến trình màu xanh lá thu ngắn mượt mà theo thời gian đếm ngược của chuỗi Combo. Đồng thời module tính toán hệ số nhân điểm thưởng qua 5 bậc từ 1.0x lên tới 2.0x, tự động đóng băng bộ đếm khi người chơi bật chế độ tạm dừng và đặt lại toàn bộ trạng thái khi để rớt mạng hoặc bắt đầu ván mới.

2.2.7. Module wz_instruction_book.js (Lớp WordzillaInstructionBook - Sách hướng dẫn tương tác)
- Quản lý hộp thoại cẩm nang dạng sách mở hai trang đặt tại sảnh chính, hỗ trợ điều hướng qua lại giữa các trang nội dung, cập nhật động chỉ số trang hiện tại trên tổng số trang và đồng bộ các thuộc tính trợ năng chuẩn WAI-ARIA (role="dialog", aria-modal="true").

2.2.8. Module wz_debug_logger.js (Lớp WordzillaDebugLogger - Hộp đen chẩn đoán ván đấu)
- Đóng vai trò công cụ giám sát toàn bộ vòng đời một phiên chơi từ lúc bắt đầu đến khi lưu dữ liệu xuống máy chủ. Mọi sự kiện quan trọng gồm MATCH_START, WORD_OK, LIFE_LOST, SPEED_UP, DB_SAVE, ERROR và MATCH_END đều được ghi lại kèm mốc thời gian tương đối tính bằng mili-giây thông qua API performance.now().
- Trên cửa sổ DevTools Console của trình duyệt, logger tự động phân nhóm nhật ký bằng console.groupCollapsed và xuất bảng tổng kết dạng console.table khi kết thúc trận đấu. Đồng thời, toàn bộ chuỗi nhật ký văn bản này được đóng gói gửi kèm sang PHP Backend để lưu thành tệp chẩn đoán phục vụ kiểm thử.

2.2.9. Module wz_main.js (Nhạc trưởng điều phối trung tâm)
Đây là tệp kết nối toàn bộ các module độc lập thành một hệ thống thống nhất:
- Điều phối luồng nhập liệu và gợi ý thời gian thực: Lắng nghe sự kiện gõ phím trên ô nhập từ, liên tục cập nhật gợi ý chữ cái mở dần trên nắp thẻ gỗ thông qua hàm syncTypingHints và kích hoạt phá hủy thẻ ngay khi khớp đáp án.
- Quản lý chuỗi hoạt ảnh mất mạng 7 nhịp: Khi một thẻ rơi qua vạch 140px, hàm playLifeLostSequence sử dụng cấu trúc dữ liệu Map (lifeBlinkTimers) để quản lý độc lập bộ định thời cho từng bông hoa sinh mệnh, tạo hiệu ứng nhấp nháy luân phiên đỏ và xám qua 7 bước cách nhau 150ms trước khi thu nhỏ và tắt hẳn bông hoa, bảo đảm không bao giờ xảy ra xung đột hiệu ứng khi người chơi mất liên tiếp hai mạng.
- Quản lý tạm dừng, thoát trận và màn hình Game Over: Điều khiển phím tắt Alt + P đóng băng đồng bộ cả engine rơi thẻ, đồng hồ Combo lẫn nhạc nền. Khi hết mạng, hàm triggerGameOver thực thi chuỗi hoạt ảnh dây chuyền gồm đóng băng sân chơi, thả bảng gỗ tổng kết trong 1.0 giây, bật hiệu ứng xuất hiện số liệu tại mốc 1.0 giây và mở khóa hai nút chức năng tại mốc 1.35 giây.
- Giao tiếp API bền vững: Gọi hàm saveSessionToDatabase gửi gói tin JSON sang api/wz_score_api.php với cờ keepalive: true, bảo đảm trình duyệt luôn hoàn tất việc truyền dữ liệu kết quả ngay cả khi người chơi đóng tab đột ngột.

2.2.10. Tầng Backend PHP và Cơ sở dữ liệu (api/wz_score_api.php & sql/wz_sql_TableInitiation.sql)
- Cấu trúc bảng dữ liệu wz_game_sessions: Được thiết kế với bộ mã utf8mb4 lưu trữ khóa chính tự tăng id, tên người chơi player_name, mức độ difficulty, điểm số score (cho phép giá trị NULL đối với các phiên thoát ngang), số từ giải đúng words_solved, trạng thái kết thúc play_status (gameover hoặc abandoned), mốc thời gian gốc created_at và cột ảo tự sinh played_at định dạng chuỗi ngày giờ chuẩn Việt Nam dd/mm/yyyy HH:ii:ss.
- Xử lý an toàn phía máy chủ (api/wz_score_api.php): Tự động nhận diện hạ tầng đang chạy là Docker hay Laragon thông qua biến môi trường DB_HOST để nạp chuỗi kết nối tương ứng. Sử dụng thư viện PDO với chế độ Prepared Statements để ngăn chặn tuyệt đối lỗ hổng SQL Injection, phân tách rạch ròi logic lưu điểm ván hoàn tất với ván bỏ dở, đồng thời ghi nối tiếp nhật ký chi tiết ra tệp logs/wz_debug_YYYY-MM-DD.txt kèm khóa ghi tệp LOCK_EX.


================================================================================
PHẦN 3: HƯỚNG DẪN TRIỂN KHAI HẠ TẦNG VÀ QUẢN TRỊ DỮ LIỆU CHO DEVELOPER
================================================================================

3.1. Vận hành nhanh bằng công cụ tự động START_WORDZILLA.bat
Tại thư mục gốc dự án, chạy tệp START_WORDZILLA.bat để mở bảng điều khiển tự động hóa:
- Chọn phím 1 (Chế độ Laragon): Hệ thống tự động dọn dẹp các tiến trình chiếm cổng 80 hoặc 3306, khởi động dịch vụ Laragon và mở trình duyệt tới địa chỉ http://localhost/wordzilla_cpnt_game/wordzilla_main.html.
- Chọn phím 2 (Chế độ Docker): Hệ thống kiểm tra Docker Engine, khởi chạy cụm container từ tệp docker-compose.yml trên cổng Web 8080 và cổng MySQL 3307 mà không gây xung đột nếu máy đang bật sẵn Laragon.

3.2. Chi tiết cấu hình cụm Docker Compose chuẩn hóa múi giờ +07:00
Tệp docker-compose.yml tổ chức hạ tầng thành hai dịch vụ liên kết nội bộ:
- Dịch vụ cơ sở dữ liệu wz-db (MySQL 8.0): Mở ánh xạ cổng 3307:3306 ra máy chủ Windows, gắn volume lưu trữ bền vững wz_mysql_data, tự động nạp kịch bản khởi tạo bảng sql/wz_sql_TableInitiation.sql ở lần chạy đầu tiên và ép tham số khởi động --default-time-zone='+07:00' để đồng bộ chính xác giờ Việt Nam.
- Dịch vụ máy chủ ứng dụng wz-web (PHP 8.3-Apache): Mở cổng 8080:80, ánh xạ trực tiếp thư mục mã nguồn hiện tại vào /var/www/html giúp mọi chỉnh sửa mã nguồn HTML, CSS, JS hoặc PHP có hiệu lực ngay lập tức trên trình duyệt mà không cần đóng gói lại image, đồng thời đồng bộ thư mục logs/ ra máy host để tiện theo dõi nhật ký.

3.3. Kết nối và truy vấn dữ liệu trên MySQL Workbench
Để kiểm tra trực tiếp lịch sử các ván đấu trong container Docker, mở MySQL Workbench (hoặc MySQL Shell) và tạo kết nối mới với các thông số:
- Hostname: 127.0.0.1
- Port: 3307 (hoặc 3306 nếu đang dùng chế độ Laragon)
- Username: root
- Password: root
- Default Schema: wordzilla_db

Sau khi kết nối thành công, nhà phát triển có thể sử dụng các câu truy vấn SQL tiêu chuẩn để giám sát hệ thống:
- Tra cứu 20 phiên chơi gần nhất bao gồm cả hoàn tất lẫn thoát ngang:
  SELECT id, player_name, difficulty, score, words_solved, play_status, played_at FROM wz_game_sessions ORDER BY id DESC LIMIT 20;
- Lọc bảng xếp hạng chính thức theo từng mức độ (loại bỏ các phiên thoát giữa chừng):
  SELECT id, player_name, difficulty, score, words_solved, played_at FROM wz_game_sessions WHERE play_status = 'gameover' AND difficulty = 'easy' ORDER BY score DESC, words_solved DESC;


================================================================================
PHẦN 4: CẤU TRÚC THƯ MỤC DỰ ÁN (PROJECT DIRECTORY TREE)
================================================================================

wordzilla_cpnt_game/
|-- api/
|   |-- wz_score_api.php              # API tiếp nhận kết quả trận đấu, lưu MySQL và ghi file log
|-- assets/
|   |-- audio/                        # Kho nhạc nền sảnh, nhạc trận đấu và hiệu ứng âm thanh
|   |-- images/                       # Tài nguyên hình ảnh thẻ gỗ, hoa, nút bấm, sách hướng dẫn
|-- css/
|   |-- wz_bg.css                     # Định kiểu không gian bầu trời, đồi cỏ và hiệu ứng môi trường
|   |-- wz_instruction.css            # Định kiểu hộp thoại sách hướng dẫn mở 2 trang
|   |-- wz_ui.css                     # Định kiểu HUD, thẻ rơi, mảnh vỡ, hội thoại và Game Over
|-- js/
|   |-- wz_bg_physics.js              # Động cơ vật lý gió dao động điều hòa cho hệ thực vật
|   |-- wz_combo.js                   # Bộ điều khiển vòng tròn tiến trình Combo SVG và hệ số nhân
|   |-- wz_debug_logger.js            # Hộp đen ghi nhận log chẩn đoán diễn biến trận đấu
|   |-- wz_dictionary.js              # Kho từ vựng song ngữ phân tầng CEFR A1-C2 và hàm chuẩn hóa
|   |-- wz_instruction_book.js        # Bộ điều khiển lật trang sách hướng dẫn tại sảnh chính
|   |-- wz_main.js                    # Nhạc trưởng trung tâm điều phối trạng thái và gọi API
|   |-- wz_slides.js                  # Quản lý màn che Sky Steel, kiểm tra tên và chuyển cảnh
|   |-- wz_word_drop.js               # Động cơ vật lý rơi thẻ 60FPS, chia 3 làn và mảnh vỡ gỗ
|-- logs/
|   |-- .gitkeep                      # Giữ cấu trúc thư mục chứa tệp log chẩn đoán hàng ngày
|-- sql/
|   |-- wz_sql_TableInitiation.sql    # Kịch bản khởi tạo database wordzilla_db và bảng dữ liệu
|   |-- wz_workbench_queries.sql      # Bộ câu lệnh SELECT mẫu phục vụ kiểm tra trên Workbench
|-- .gitignore                        # Loại trừ tệp log cá nhân và tệp tạm hệ điều hành khỏi Git
|-- Dockerfile                        # Cấu hình đóng gói môi trường PHP 8.3-Apache kèm PDO MySQL
|-- docker-compose.yml                # Điều phối cụm container Web (8080) và MySQL 8.0 (3307)
|-- README.md                         # Tài liệu hướng dẫn người dùng và kiến trúc hệ thống
|-- START_WORDZILLA.bat               # Công cụ khởi chạy nhanh 1 chạm cho Laragon hoặc Docker
|-- wordzilla_main.html               # Tệp giao diện chính của Web Component WordZilla
