-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Des 2026 pada 15.08
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_modalbareng`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `laporan_progres`
--

CREATE TABLE `laporan_progres` (
  `id_progres` int(11) NOT NULL,
  `id_proposal` int(11) NOT NULL,
  `judul_update` varchar(120) NOT NULL,
  `keterangan` text NOT NULL,
  `foto_progres` varchar(255) DEFAULT NULL,
  `tanggal_update` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `laporan_progres`
--

INSERT INTO `laporan_progres` (`id_progres`, `id_proposal`, `judul_update`, `keterangan`, `foto_progres`, `tanggal_update`) VALUES
(1, 1, 'Hari ke-5: Persiapan Biopond & Penebaran Larva', 'Rak biopond sudah siap, media pakan organik terkelola baik, dan larva awal mulai aktif.', NULL, '2026-12-05 16:31:40'),
(2, 2, 'Hari 6 - Planning', 'rencana part 2 tayang di bioskop malaysia dan burundi', NULL, '2026-12-06 13:48:49');

-- --------------------------------------------------------

--
-- Struktur dari tabel `patungan`
--

CREATE TABLE `patungan` (
  `id_patungan` int(11) NOT NULL,
  `id_proposal` int(11) NOT NULL,
  `id_pemodal` int(11) NOT NULL,
  `nominal` decimal(12,2) NOT NULL,
  `bukti_transfer` varchar(255) DEFAULT NULL,
  `status_konfirmasi` enum('menunggu','terkonfirmasi','ditolak') NOT NULL DEFAULT 'menunggu',
  `tanggal_patungan` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `patungan`
--

INSERT INTO `patungan` (`id_patungan`, `id_proposal`, `id_pemodal`, `nominal`, `bukti_transfer`, `status_konfirmasi`, `tanggal_patungan`) VALUES
(1, 1, 3, 120000.00, NULL, 'menunggu', '2026-12-05 16:31:40'),
(10, 2, 3, 350000.00, NULL, 'terkonfirmasi', '2026-12-06 13:45:48'),
(11, 2, 3, 12000000.00, NULL, 'terkonfirmasi', '2026-12-06 13:46:06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `proposal_usaha`
--

CREATE TABLE `proposal_usaha` (
  `id_proposal` int(11) NOT NULL,
  `id_perintis` int(11) NOT NULL,
  `nama_usaha` varchar(120) NOT NULL,
  `jenis_budidaya` enum('Makanan Minum','Industri kreatif','Budidaya','Manufaktur','Lainnya') NOT NULL,
  `tanggal_mulai_usaha` date NOT NULL,
  `link_bukti_usaha` varchar(255) NOT NULL,
  `foto_lokasi` varchar(255) DEFAULT NULL,
  `deskripsi_rencana` text NOT NULL,
  `durasi_siklus_hari` int(11) NOT NULL,
  `target_dana` decimal(12,2) NOT NULL,
  `dana_terkumpul` decimal(12,2) NOT NULL DEFAULT 0.00,
  `skema_apresiasi` enum('bagi_hasil','produk_panen') NOT NULL,
  `catatan_skema` varchar(255) NOT NULL,
  `status` enum('menunggu','aktif','terdanai','selesai','ditolak') NOT NULL DEFAULT 'menunggu',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `proposal_usaha`
--

INSERT INTO `proposal_usaha` (`id_proposal`, `id_perintis`, `nama_usaha`, `jenis_budidaya`, `tanggal_mulai_usaha`, `link_bukti_usaha`, `foto_lokasi`, `deskripsi_rencana`, `durasi_siklus_hari`, `target_dana`, `dana_terkumpul`, `skema_apresiasi`, `catatan_skema`, `status`, `created_at`) VALUES
(1, 2, 'BSF Rumahan Mandiri - Siklus Batch 8', '', '2026-04-05', 'https://instagram.com/bsfrumahan.demo', NULL, 'Penambahan rak biopond pembesaran dan stok pakan organik untuk siklus panen maggot segar dan kasgot.', 25, 1500000.00, 120000.00, 'bagi_hasil', 'Modal pokok kembali setelah panen hari ke-25 ditambah bagi hasil proporsional dari keuntungan bersih siklus.', 'selesai', '2026-12-05 16:31:40'),
(2, 2, 'ANIMASI ONE FOR ALL', 'Industri kreatif', '2026-12-06', 'google.com', NULL, 'DORONG ANIMASI AI HEMAT BUDGET', 90, 14000000.00, 12350000.00, 'bagi_hasil', 'PRESENTASI 20%', 'menunggu', '2026-12-06 12:58:33'),
(3, 2, 'ARANG BATOK UNTUK EKSPOR', 'Manufaktur', '2026-12-06', 'google.com', NULL, 'EKSPOR CHINA DAN TIMOR LESTE', 100, 5000000.00, 0.00, 'bagi_hasil', 'PRESENTASI 25%', 'menunggu', '2026-12-06 13:52:39'),
(4, 5, 'MIE AYAM SWIKE 89', 'Makanan Minum', '2026-12-06', 'google.com', NULL, 'INGIN BUKA CABANG DEKAT PUSAT', 30, 30000000.00, 0.00, 'bagi_hasil', '20%', 'menunggu', '2026-12-06 14:02:56');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `no_wa` varchar(20) NOT NULL,
  `role` enum('perintis','pemodal','admin') NOT NULL DEFAULT 'pemodal',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id_user`, `nama_lengkap`, `email`, `password`, `no_wa`, `role`, `created_at`) VALUES
(1, 'Musa', 'admin@modalbareng.id', 'admin123', '081200221001', 'admin', '2026-12-05 16:31:40'),
(2, 'Rangga ', 'perintis@modalbareng.id', '123456', '08139229022', 'perintis', '2026-12-05 16:31:40'),
(3, 'Arkan', 'pemodal@modalbareng.id', 'harapanjaya', '08129020201', 'pemodal', '2026-12-05 16:31:40'),
(5, 'daniel', 'investor@modalbareng.id', '111111', '0887218218', 'perintis', '2026-12-06 13:59:46');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `laporan_progres`
--
ALTER TABLE `laporan_progres`
  ADD PRIMARY KEY (`id_progres`),
  ADD KEY `fk_progres_proposal` (`id_proposal`);

--
-- Indeks untuk tabel `patungan`
--
ALTER TABLE `patungan`
  ADD PRIMARY KEY (`id_patungan`),
  ADD KEY `fk_patungan_proposal` (`id_proposal`),
  ADD KEY `fk_patungan_pemodal` (`id_pemodal`);

--
-- Indeks untuk tabel `proposal_usaha`
--
ALTER TABLE `proposal_usaha`
  ADD PRIMARY KEY (`id_proposal`),
  ADD KEY `fk_proposal_perintis` (`id_perintis`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `laporan_progres`
--
ALTER TABLE `laporan_progres`
  MODIFY `id_progres` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `patungan`
--
ALTER TABLE `patungan`
  MODIFY `id_patungan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `proposal_usaha`
--
ALTER TABLE `proposal_usaha`
  MODIFY `id_proposal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `laporan_progres`
--
ALTER TABLE `laporan_progres`
  ADD CONSTRAINT `fk_progres_proposal` FOREIGN KEY (`id_proposal`) REFERENCES `proposal_usaha` (`id_proposal`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `patungan`
--
ALTER TABLE `patungan`
  ADD CONSTRAINT `fk_patungan_pemodal` FOREIGN KEY (`id_pemodal`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_patungan_proposal` FOREIGN KEY (`id_proposal`) REFERENCES `proposal_usaha` (`id_proposal`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `proposal_usaha`
--
ALTER TABLE `proposal_usaha`
  ADD CONSTRAINT `fk_proposal_perintis` FOREIGN KEY (`id_perintis`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
