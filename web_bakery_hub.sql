-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th10 29, 2026 lúc 04:56 PM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `web_van_phong_pham`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chi_tiet_don_hang`
--

CREATE TABLE `chi_tiet_don_hang` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `don_hang_id` bigint(20) UNSIGNED NOT NULL,
  `san_pham_id` bigint(20) UNSIGNED NOT NULL,
  `so_luong` int(10) UNSIGNED NOT NULL,
  `don_gia` decimal(12,2) NOT NULL,
  `thanh_tien` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chi_tiet_don_hang`
--

INSERT INTO `chi_tiet_don_hang` (`id`, `don_hang_id`, `san_pham_id`, `so_luong`, `don_gia`, `thanh_tien`, `created_at`, `updated_at`) VALUES
(2, 2, 5, 1, 22000.00, 22000.00, '2026-11-27 08:10:11', '2026-11-27 08:10:11'),
(3, 2, 4, 1, 7000.00, 7000.00, '2026-11-27 08:10:11', '2026-11-27 08:10:11'),
(4, 3, 2, 2, 85000.00, 170000.00, '2026-11-27 08:11:08', '2026-11-27 08:11:08'),
(5, 3, 1, 1, 5000.00, 5000.00, '2026-11-27 08:11:08', '2026-11-27 08:11:08');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chi_tiet_phieu_nhap`
--

CREATE TABLE `chi_tiet_phieu_nhap` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `phieu_nhap_id` bigint(20) UNSIGNED NOT NULL,
  `san_pham_id` bigint(20) UNSIGNED NOT NULL,
  `so_luong_nhap` int(10) UNSIGNED NOT NULL,
  `gia_nhap` decimal(12,2) NOT NULL,
  `thanh_tien` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chi_tiet_phieu_nhap`
--

INSERT INTO `chi_tiet_phieu_nhap` (`id`, `phieu_nhap_id`, `san_pham_id`, `so_luong_nhap`, `gia_nhap`, `thanh_tien`, `created_at`, `updated_at`) VALUES
(1, 1, 6, 2, 15000.00, 30000.00, '2026-11-27 08:52:16', '2026-11-27 08:52:16'),
(2, 2, 6, 1, 15000.00, 15000.00, '2026-11-27 08:55:16', '2026-11-27 08:55:16'),
(3, 3, 6, 1, 10000.00, 10000.00, '2026-11-27 08:58:49', '2026-11-27 08:58:49');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danh_muc`
--

CREATE TABLE `danh_muc` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ten_danh_muc` varchar(120) NOT NULL,
  `duong_dan` varchar(140) NOT NULL,
  `mo_ta` text DEFAULT NULL,
  `trang_thai` enum('hien','an') NOT NULL DEFAULT 'hien',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `danh_muc`
--

INSERT INTO `danh_muc` (`id`, `ten_danh_muc`, `duong_dan`, `mo_ta`, `trang_thai`, `created_at`, `updated_at`) VALUES
(1, 'Bút viết', 'but-viet', 'Bút bi, bút gel, bút highlight, bút chì', 'hien', '2026-11-27 00:40:47', '2026-11-27 00:40:47'),
(2, 'Tập & Sổ tay', 'tap-so-tay', 'Tập học sinh, sổ lò xo, sổ ghi chép', 'hien', '2026-11-27 00:40:47', '2026-11-27 00:40:47'),
(3, 'Dụng cụ học tập', 'dung-cu-hoc-tap', 'Thước kẻ, gôm tẩy, bấm kim, keo dán', 'hien', '2026-11-27 00:40:47', '2026-11-27 00:40:47'),
(4, 'Giấy in & Bìa hồ sơ', 'giay-in-bia-ho-so', 'Giấy A4, bìa lá, file tài liệu văn phòng', 'hien', '2026-11-27 00:40:47', '2026-11-27 00:40:47'),
(5, 'Dụng cụ văn phòng', 'dung-cu-van-phong', 'Cung cấp các vật dụng thiết yếu phục vụ công việc văn phòng như bấm kim, kẹp giấy, băng keo, dao rọc giấy và hồ dán, giúp công việc trở nên thuận tiện, gọn gàng và hiệu quả hơn.', 'hien', '2026-11-27 08:38:50', '2026-11-27 09:24:11');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `don_hang`
--

CREATE TABLE `don_hang` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ma_don_hang` varchar(40) NOT NULL,
  `nguoi_dung_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ten_nguoi_nhan` varchar(100) NOT NULL,
  `sdt_nguoi_nhan` varchar(20) NOT NULL,
  `dia_chi_giao` text NOT NULL,
  `ghi_chu` text DEFAULT NULL,
  `phuong_thuc_thanh_toan` enum('cod','chuyen_khoan') NOT NULL DEFAULT 'cod',
  `tam_tinh` decimal(12,2) NOT NULL,
  `ma_giam_gia_id` bigint(20) UNSIGNED DEFAULT NULL,
  `so_tien_giam` decimal(12,2) NOT NULL DEFAULT 0.00,
  `tong_thanh_toan` decimal(12,2) NOT NULL,
  `trang_thai` enum('cho_xac_nhan','dang_giao','hoan_tat','da_huy') NOT NULL DEFAULT 'cho_xac_nhan',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `don_hang`
--

INSERT INTO `don_hang` (`id`, `ma_don_hang`, `nguoi_dung_id`, `ten_nguoi_nhan`, `sdt_nguoi_nhan`, `dia_chi_giao`, `ghi_chu`, `phuong_thuc_thanh_toan`, `tam_tinh`, `ma_giam_gia_id`, `so_tien_giam`, `tong_thanh_toan`, `trang_thai`, `created_at`, `updated_at`) VALUES
(2, 'DH261127151011K1M', 3, 'Trương Quốc Thắng', '0987654', '12 Phạm Cự Lượng, Long Xuyên, An Giang', NULL, 'cod', 29000.00, NULL, 0.00, 29000.00, 'dang_giao', '2026-11-27 08:10:11', '2026-11-27 09:50:34'),
(3, 'DH261127151108KKC', 3, 'Trương Quốc Thắng', '0987654', '12 Phạm Cự Lượng, Long Xuyên, An Giang', NULL, 'cod', 175000.00, 1, 17500.00, 157500.00, 'da_huy', '2026-11-27 08:11:08', '2026-11-27 08:12:48');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ma_giam_gia`
--

CREATE TABLE `ma_giam_gia` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ma_code` varchar(50) NOT NULL,
  `ten_chuong_trinh` varchar(150) NOT NULL,
  `loai_giam` enum('phan_tram','so_tien') NOT NULL,
  `gia_tri_giam` decimal(12,2) NOT NULL,
  `giam_toi_da` decimal(12,2) DEFAULT NULL,
  `don_hang_toi_thieu` decimal(12,2) NOT NULL DEFAULT 0.00,
  `so_luong_toi_da` int(10) UNSIGNED DEFAULT NULL,
  `da_su_dung` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `ngay_bat_dau` datetime DEFAULT NULL,
  `ngay_ket_thuc` datetime DEFAULT NULL,
  `trang_thai` enum('kich_hoat','tam_dung') NOT NULL DEFAULT 'kich_hoat',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `ma_giam_gia`
--

INSERT INTO `ma_giam_gia` (`id`, `ma_code`, `ten_chuong_trinh`, `loai_giam`, `gia_tri_giam`, `giam_toi_da`, `don_hang_toi_thieu`, `so_luong_toi_da`, `da_su_dung`, `ngay_bat_dau`, `ngay_ket_thuc`, `trang_thai`, `created_at`, `updated_at`) VALUES
(1, 'GIAM10', 'Giảm 10% đơn từ 100.000đ', 'phan_tram', 10.00, 30000.00, 100000.00, 100, 0, '2026-11-26 07:40:47', '2027-01-27 07:40:47', 'kich_hoat', '2026-11-27 00:40:47', '2026-11-27 08:12:48'),
(2, 'VPP25', 'Giảm 25k đơn từ 95k', 'so_tien', 25000.00, 25000.00, 95000.00, 120, 0, '2026-11-26 00:05:00', '2026-12-31 00:05:00', 'kich_hoat', '2026-11-27 10:07:52', '2026-11-27 10:14:40');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_26_061131_create_nguoi_dung_table', 1),
(5, '2026_11_26_061137_create_danh_muc_table', 1),
(6, '2026_11_26_061144_create_san_pham_table', 1),
(7, '2026_11_26_061148_create_ma_giam_gia_table', 1),
(8, '2026_11_26_061151_create_don_hang_table', 1),
(9, '2026_11_26_061154_create_chi_tiet_don_hang_table', 1),
(10, '2026_11_26_061157_create_nhat_ky_kho_table', 1),
(11, '2026_11_26_061208_create_phieu_nhap_table', 1),
(12, '2026_11_26_061210_create_chi_tiet_phieu_nhap_table', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nguoi_dung`
--

CREATE TABLE `nguoi_dung` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ho_ten` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `mat_khau` varchar(255) NOT NULL,
  `so_dien_thoai` varchar(20) DEFAULT NULL,
  `dia_chi` text DEFAULT NULL,
  `vai_tro` enum('khach_hang','admin') NOT NULL DEFAULT 'khach_hang',
  `trang_thai` enum('hoat_dong','bi_khoa') NOT NULL DEFAULT 'hoat_dong',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nguoi_dung`
--

INSERT INTO `nguoi_dung` (`id`, `ho_ten`, `email`, `mat_khau`, `so_dien_thoai`, `dia_chi`, `vai_tro`, `trang_thai`, `created_at`, `updated_at`) VALUES
(1, 'Quản Trị Viên', 'admin@vanphongpham.local', '$2y$12$u.K3tJUC.7B5jezYRmz4AuuH0wy3Ratm3zp4XIlw728qqyM.CMmg6', '0901234567', 'Long Xuyên, An Giang', 'admin', 'hoat_dong', '2026-11-27 00:40:47', '2026-11-27 00:40:47'),
(2, 'Nguyễn Văn A', 'khachhang@vanphongpham.local', '$2y$12$p9naduXAsjoCJOsRrkCnguGKezdtZFNcmueKrxwThNrbMvD7tiKqu', '0912345678', 'Long Xuyên, An Giang', 'khach_hang', 'hoat_dong', '2026-11-27 00:40:47', '2026-11-27 00:40:47'),
(3, 'Trương Quốc Thắng', 'thang@gmail.com', '$2y$12$nxdHuP.hQcvjCK5E7UlqeenExsD4sbULXuKgv0jrIDF4TA6SNpK1G', '0987654', '12 Phạm Cự Lượng, Long Xuyên, An Giang', 'khach_hang', 'hoat_dong', '2026-11-27 06:59:39', '2026-11-27 07:00:17');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhat_ky_kho`
--

CREATE TABLE `nhat_ky_kho` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `san_pham_id` bigint(20) UNSIGNED NOT NULL,
  `nguoi_thuc_hien_id` bigint(20) UNSIGNED DEFAULT NULL,
  `loai_bien_dong` enum('nhap_kho','xuat_ban','hoan_tra','dieu_chinh') NOT NULL,
  `so_luong_thay_doi` int(11) NOT NULL,
  `ton_sau_bien_dong` int(10) UNSIGNED NOT NULL,
  `ghi_chu` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhat_ky_kho`
--

INSERT INTO `nhat_ky_kho` (`id`, `san_pham_id`, `nguoi_thuc_hien_id`, `loai_bien_dong`, `so_luong_thay_doi`, `ton_sau_bien_dong`, `ghi_chu`, `created_at`, `updated_at`) VALUES
(1, 5, 3, 'xuat_ban', -1, 49, 'Khách đặt đơn DH261127151011K1M', '2026-11-27 08:10:11', '2026-11-27 08:10:11'),
(2, 4, 3, 'xuat_ban', -1, 119, 'Khách đặt đơn DH261127151011K1M', '2026-11-27 08:10:11', '2026-11-27 08:10:11'),
(3, 2, 3, 'xuat_ban', -2, 33, 'Khách đặt đơn DH261127151108KKC', '2026-11-27 08:11:08', '2026-11-27 08:11:08'),
(4, 1, 3, 'xuat_ban', -1, 99, 'Khách đặt đơn DH261127151108KKC', '2026-11-27 08:11:08', '2026-11-27 08:11:08'),
(5, 2, 3, 'hoan_tra', 2, 35, 'Khách hủy đơn DH261127151108KKC', '2026-11-27 08:12:48', '2026-11-27 08:12:48'),
(6, 1, 3, 'hoan_tra', 1, 100, 'Khách hủy đơn DH261127151108KKC', '2026-11-27 08:12:48', '2026-11-27 08:12:48'),
(7, 6, 1, 'nhap_kho', 2, 7, 'Nhập kho theo phiếu PN261127155216Z0D - nhập hàng tuần', '2026-11-27 08:52:16', '2026-11-27 08:52:16'),
(8, 6, 1, 'nhap_kho', 1, 8, 'Nhập kho theo phiếu PN261127155516DDF - nhập hàng tuần', '2026-11-27 08:55:16', '2026-11-27 08:55:16'),
(9, 6, 1, 'nhap_kho', 1, 9, 'Nhập kho theo phiếu PN261127155849XWK - ádfasfd', '2026-11-27 08:58:49', '2026-11-27 08:58:49'),
(10, 6, 1, 'dieu_chinh', -2, 7, 'hư hại', '2026-11-27 09:00:43', '2026-11-27 09:00:43');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phieu_nhap`
--

CREATE TABLE `phieu_nhap` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ma_phieu_nhap` varchar(40) NOT NULL,
  `nguoi_lap_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nha_cung_cap` varchar(150) DEFAULT NULL,
  `ngay_nhap` datetime NOT NULL,
  `tong_tien_nhap` decimal(12,2) NOT NULL DEFAULT 0.00,
  `ghi_chu` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phieu_nhap`
--

INSERT INTO `phieu_nhap` (`id`, `ma_phieu_nhap`, `nguoi_lap_id`, `nha_cung_cap`, `ngay_nhap`, `tong_tien_nhap`, `ghi_chu`, `created_at`, `updated_at`) VALUES
(1, 'PN261127155216Z0D', 1, 'Hồng Hà', '2026-11-27 15:52:16', 30000.00, 'nhập hàng tuần', '2026-11-27 08:52:16', '2026-11-27 08:52:16'),
(2, 'PN261127155516DDF', 1, 'Hồng Hà', '2026-11-27 15:55:16', 15000.00, 'nhập hàng tuần', '2026-11-27 08:55:16', '2026-11-27 08:55:16'),
(3, 'PN261127155849XWK', 1, 'abc', '2026-11-27 15:58:49', 10000.00, 'ádfasfd', '2026-11-27 08:58:49', '2026-11-27 08:58:49');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `san_pham`
--

CREATE TABLE `san_pham` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `danh_muc_id` bigint(20) UNSIGNED NOT NULL,
  `ten_san_pham` varchar(180) NOT NULL,
  `duong_dan` varchar(200) NOT NULL,
  `don_vi_tinh` varchar(30) NOT NULL DEFAULT 'cay',
  `gia_ban` decimal(12,2) NOT NULL,
  `so_luong_ton` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `hinh_anh` varchar(255) DEFAULT NULL,
  `mo_ta` text DEFAULT NULL,
  `trang_thai` enum('hien','an') NOT NULL DEFAULT 'hien',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `san_pham`
--

INSERT INTO `san_pham` (`id`, `danh_muc_id`, `ten_san_pham`, `duong_dan`, `don_vi_tinh`, `gia_ban`, `so_luong_ton`, `hinh_anh`, `mo_ta`, `trang_thai`, `created_at`, `updated_at`) VALUES
(1, 1, 'Bút bi mực xanh nét 0.5mm', 'but-bi-muc-xanh-net-0-5mm', 'cay', 5000.00, 100, 'san_pham/but_bi_xanh.jpg', 'Bút bi viết trơn đều mực, phù hợp ghi chép hằng ngày.', 'hien', '2026-11-27 00:40:47', '2026-11-27 08:12:48'),
(2, 1, 'Hộp 12 bút highlight pastel', 'hop-12-but-highlight-pastel', 'hop', 85000.00, 35, 'san_pham/hop_12_but_highlight.jpg', 'Bộ bút dạ quang tông màu pastel dịu mắt, không lem mực.', 'hien', '2026-11-27 00:40:47', '2026-11-27 08:12:48'),
(3, 2, 'Tập học sinh 200 trang 4 ô ly', 'tap-hoc-sinh-200-trang-4-o-ly', 'cuon', 15000.00, 80, 'san_pham/vo_200_trang_4OLy.jpg', 'Giấy trắng chống lóa, in ô ly rõ nét.', 'hien', '2026-11-27 00:40:47', '2026-11-27 00:40:47'),
(4, 3, 'Gôm tẩy trắng không bụi', 'gom-tay-trang-khong-bui', 'vien', 7000.00, 119, 'san_pham/gom_tay_trang_khong_bui.jpg', 'Tẩy sạch chì mà không làm rách bề mặt giấy.', 'hien', '2026-11-27 00:40:47', '2026-11-27 08:10:11'),
(5, 4, 'Xấp bìa lá A4 trong suốt (10 cái)', 'xap-bia-la-a4-trong-suot-10-cai', 'xap', 22000.00, 49, 'san_pham/xap_bia_la_a4_trong.jpg', 'Nhựa dẻo bền đẹp, lưu trữ tài liệu gọn gàng.', 'hien', '2026-11-27 00:40:47', '2026-11-27 08:10:11'),
(6, 5, 'Dao rọc giấy', 'dao-roc-giay', 'cay', 30000.00, 7, 'san_pham/kFcW0UJ4py5cmjhhq5yBvV0XPHHTUOD12cL5FHrF.webp', 'Dao rọc giấy tiện dụng, giúp cắt giấy, bìa carton và các vật liệu mỏng nhanh chóng, chính xác.', 'hien', '2026-11-27 08:47:54', '2026-11-27 09:24:06');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('wxc6ZJOXRH75iZeUG4dGa0Nay9dFnT2SXPFOI1N6', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXV2OWhycWtNbXQ4MEs5QTZNTVR1RFhEYnBBOFdGcU95dU96UXdpciI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo5OiJ0cmFuZ19jaHUiO319', 1795799995);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Chỉ mục cho bảng `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Chỉ mục cho bảng `chi_tiet_don_hang`
--
ALTER TABLE `chi_tiet_don_hang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chi_tiet_don_hang_don_hang_id_foreign` (`don_hang_id`),
  ADD KEY `chi_tiet_don_hang_san_pham_id_foreign` (`san_pham_id`);

--
-- Chỉ mục cho bảng `chi_tiet_phieu_nhap`
--
ALTER TABLE `chi_tiet_phieu_nhap`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chi_tiet_phieu_nhap_phieu_nhap_id_foreign` (`phieu_nhap_id`),
  ADD KEY `chi_tiet_phieu_nhap_san_pham_id_foreign` (`san_pham_id`);

--
-- Chỉ mục cho bảng `danh_muc`
--
ALTER TABLE `danh_muc`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `danh_muc_duong_dan_unique` (`duong_dan`);

--
-- Chỉ mục cho bảng `don_hang`
--
ALTER TABLE `don_hang`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `don_hang_ma_don_hang_unique` (`ma_don_hang`),
  ADD KEY `don_hang_nguoi_dung_id_foreign` (`nguoi_dung_id`),
  ADD KEY `don_hang_ma_giam_gia_id_foreign` (`ma_giam_gia_id`);

--
-- Chỉ mục cho bảng `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Chỉ mục cho bảng `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Chỉ mục cho bảng `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `ma_giam_gia`
--
ALTER TABLE `ma_giam_gia`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ma_giam_gia_ma_code_unique` (`ma_code`);

--
-- Chỉ mục cho bảng `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nguoi_dung`
--
ALTER TABLE `nguoi_dung`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nguoi_dung_email_unique` (`email`);

--
-- Chỉ mục cho bảng `nhat_ky_kho`
--
ALTER TABLE `nhat_ky_kho`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nhat_ky_kho_san_pham_id_foreign` (`san_pham_id`),
  ADD KEY `nhat_ky_kho_nguoi_thuc_hien_id_foreign` (`nguoi_thuc_hien_id`);

--
-- Chỉ mục cho bảng `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Chỉ mục cho bảng `phieu_nhap`
--
ALTER TABLE `phieu_nhap`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phieu_nhap_ma_phieu_nhap_unique` (`ma_phieu_nhap`),
  ADD KEY `phieu_nhap_nguoi_lap_id_foreign` (`nguoi_lap_id`);

--
-- Chỉ mục cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `san_pham_duong_dan_unique` (`duong_dan`),
  ADD KEY `san_pham_danh_muc_id_foreign` (`danh_muc_id`);

--
-- Chỉ mục cho bảng `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `chi_tiet_don_hang`
--
ALTER TABLE `chi_tiet_don_hang`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `chi_tiet_phieu_nhap`
--
ALTER TABLE `chi_tiet_phieu_nhap`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `danh_muc`
--
ALTER TABLE `danh_muc`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `don_hang`
--
ALTER TABLE `don_hang`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `ma_giam_gia`
--
ALTER TABLE `ma_giam_gia`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `nguoi_dung`
--
ALTER TABLE `nguoi_dung`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `nhat_ky_kho`
--
ALTER TABLE `nhat_ky_kho`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `phieu_nhap`
--
ALTER TABLE `phieu_nhap`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `chi_tiet_don_hang`
--
ALTER TABLE `chi_tiet_don_hang`
  ADD CONSTRAINT `chi_tiet_don_hang_don_hang_id_foreign` FOREIGN KEY (`don_hang_id`) REFERENCES `don_hang` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chi_tiet_don_hang_san_pham_id_foreign` FOREIGN KEY (`san_pham_id`) REFERENCES `san_pham` (`id`);

--
-- Các ràng buộc cho bảng `chi_tiet_phieu_nhap`
--
ALTER TABLE `chi_tiet_phieu_nhap`
  ADD CONSTRAINT `chi_tiet_phieu_nhap_phieu_nhap_id_foreign` FOREIGN KEY (`phieu_nhap_id`) REFERENCES `phieu_nhap` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chi_tiet_phieu_nhap_san_pham_id_foreign` FOREIGN KEY (`san_pham_id`) REFERENCES `san_pham` (`id`);

--
-- Các ràng buộc cho bảng `don_hang`
--
ALTER TABLE `don_hang`
  ADD CONSTRAINT `don_hang_ma_giam_gia_id_foreign` FOREIGN KEY (`ma_giam_gia_id`) REFERENCES `ma_giam_gia` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `don_hang_nguoi_dung_id_foreign` FOREIGN KEY (`nguoi_dung_id`) REFERENCES `nguoi_dung` (`id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `nhat_ky_kho`
--
ALTER TABLE `nhat_ky_kho`
  ADD CONSTRAINT `nhat_ky_kho_nguoi_thuc_hien_id_foreign` FOREIGN KEY (`nguoi_thuc_hien_id`) REFERENCES `nguoi_dung` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `nhat_ky_kho_san_pham_id_foreign` FOREIGN KEY (`san_pham_id`) REFERENCES `san_pham` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `phieu_nhap`
--
ALTER TABLE `phieu_nhap`
  ADD CONSTRAINT `phieu_nhap_nguoi_lap_id_foreign` FOREIGN KEY (`nguoi_lap_id`) REFERENCES `nguoi_dung` (`id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  ADD CONSTRAINT `san_pham_danh_muc_id_foreign` FOREIGN KEY (`danh_muc_id`) REFERENCES `danh_muc` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
