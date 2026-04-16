# 📰 NEWS APP FLUTTER

## 📌 1. Giới thiệu dự án

News App là ứng dụng di động được xây dựng bằng Flutter nhằm mục đích quản lý và hiển thị tin tức cá nhân. Ứng dụng cho phép người dùng xem danh sách bài viết, tìm kiếm nội dung, xem chi tiết và lưu lại các bài viết yêu thích.

Dữ liệu được lấy từ Mock API (`jsonplaceholder`) kết hợp với hình ảnh ngẫu nhiên để mô phỏng một ứng dụng tin tức thực tế.

---

## 🎯 2. Mục tiêu dự án

* Áp dụng kiến thức Flutter để xây dựng ứng dụng thực tế
* Hiểu và sử dụng thư viện quản lý trạng thái (Provider)
* Xây dựng giao diện UI/UX hiện đại
* Làm quen với việc gọi API và xử lý dữ liệu
* Áp dụng mô hình Clean Architecture cơ bản

---

## 🚀 3. Chức năng chính

### 🏠 3.1. Màn hình danh sách tin tức (Home Screen)

* Hiển thị danh sách bài viết từ API
* Mỗi bài viết bao gồm:

  * Hình ảnh minh họa
  * Tiêu đề (Title)
  * Mô tả ngắn (Description)
* Hỗ trợ **tìm kiếm bài viết theo tiêu đề**
* Hỗ trợ **Pull-to-refresh** để cập nhật dữ liệu
* Có nút ❤️ để:

  * Thêm bài viết vào danh sách yêu thích
  * Xóa bài viết khỏi danh sách yêu thích
* Hiển thị thông báo (SnackBar) khi thao tác thành công

---

### 📄 3.2. Màn hình chi tiết (Detail Screen)

* Hiển thị đầy đủ nội dung bài viết
* Giao diện:

  * Ảnh lớn (header)
  * Nội dung dạng bài viết (blog style)
* Có nút ❤️ nổi (Floating Button) để:

  * Thêm / xóa khỏi danh sách yêu thích
* Có thể quay lại màn hình trước

---

### ❤️ 3.3. Màn hình yêu thích (Favorite Screen)

* Hiển thị danh sách các bài viết đã được đánh dấu yêu thích
* Giao diện đồng bộ với Home Screen
* Cho phép:

  * Xem chi tiết bài viết
  * Xóa khỏi danh sách yêu thích
* Hiển thị trạng thái khi danh sách rỗng

---

### 🔍 3.4. Tìm kiếm (Search)

* Tìm kiếm bài viết theo tiêu đề
* Kết quả cập nhật theo thời gian thực khi người dùng nhập

---

### ⚠️ 3.5. Xử lý lỗi và trải nghiệm người dùng

* Hiển thị **CircularProgressIndicator** khi đang tải dữ liệu
* Hiển thị **SnackBar** khi:

  * Lỗi kết nối mạng
  * API không phản hồi
* Hiển thị thông báo khi không có dữ liệu

---

## ⚙️ 4. Công nghệ sử dụng

| Công nghệ       | Mô tả                         |
| --------------- | ----------------------------- |
| Flutter         | Framework phát triển ứng dụng |
| Provider        | Quản lý trạng thái            |
| HTTP            | Gọi API                       |
| Material Design | Thiết kế giao diện            |

---

## 🧠 5. Quản lý trạng thái (Provider)

Ứng dụng sử dụng thư viện **Provider** để quản lý trạng thái.

* Dữ liệu được lưu trong `PostProvider`
* Khi dữ liệu thay đổi:

  * Gọi `notifyListeners()`
  * UI tự động cập nhật
* Quản lý:

  * Danh sách bài viết
  * Danh sách yêu thích
  * Trạng thái loading
  * Thông báo lỗi

---

## 🏗 6. Kiến trúc ứng dụng

Ứng dụng được xây dựng theo mô hình Clean Architecture đơn giản:

```
lib/
│
├── models/        # Định nghĩa dữ liệu (Post)
├── services/      # Gọi API (ApiService)
├── viewmodels/    # Quản lý state (Provider)
├── views/         # Giao diện (Screens)
└── main.dart      # Điểm bắt đầu ứng dụng
```

---

## 🔄 7. Luồng hoạt động của ứng dụng

```
API → Service → Provider → UI
```

Chi tiết:

1. UI gọi `fetchPosts()`
2. Provider gọi API thông qua Service
3. Dữ liệu được parse thành Model
4. Provider lưu dữ liệu
5. Gọi `notifyListeners()`
6. UI tự động cập nhật

---

## 🎨 8. Giao diện & UX

* Thiết kế theo Material Design
* Sử dụng:

  * Card layout
  * Gradient AppBar
  * Image overlay
* Hiệu ứng:

  * Pull-to-refresh
  * SnackBar feedback
* Trải nghiệm mượt mà và trực quan

---

## 📦 9. Cài đặt và chạy ứng dụng

```bash
git clone https://github.com/your-username/news_app_flutter.git
cd news_app_flutter
flutter pub get
flutter run
```
