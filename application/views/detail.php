<?php
defined('BASEPATH') OR exit('No direct script access allowed');

$lines = preg_split('/\r\n|\r|\n/', trim((string) $katalog->deskripsi));
$summary_lines = array();
$features = array();
foreach ($lines as $line) {
    $trimmed = trim($line);
    if ($trimmed === '') continue;
    if (preg_match('/^(?:•|-|\*)\s*(.+)$/u', $trimmed, $m)) {
        $features[] = $m[1];
    } else {
        $summary_lines[] = $trimmed;
    }
}
?>

<section class="py-16">
    <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
        <a href="<?= base_url('#katalog') ?>" class="inline-flex items-center gap-2 text-xs font-semibold text-slate-500 hover:text-gold-600 transition">
            <i class="fa-solid fa-arrow-left"></i> Kembali ke Katalog Paket
        </a>

        <div class="mt-8 grid grid-cols-1 lg:grid-cols-12 gap-10 items-start">
            <div class="lg:col-span-6 space-y-5">
                <div class="overflow-hidden rounded-[2rem] border border-stone-200 shadow-lg bg-white">
                    <img src="<?= base_url('uploads/katalog/' . $katalog->gambar) ?>" alt="<?= html_escape($katalog->nama_paket) ?>" class="w-full h-80 sm:h-[420px] object-cover">
                </div>

                <div class="grid grid-cols-3 gap-3">
                    <div class="bg-white border border-stone-200 rounded-2xl p-4 text-center shadow-sm">
                        <i class="fa-solid fa-comments text-gold-600 text-lg mb-2"></i>
                        <p class="text-[11px] font-bold text-slate-800">Konsultasi Gratis</p>
                        <p class="text-[10px] text-slate-400 mt-0.5">Konsep & Rundown</p>
                    </div>
                    <div class="bg-white border border-stone-200 rounded-2xl p-4 text-center shadow-sm">
                        <i class="fa-solid fa-award text-gold-600 text-lg mb-2"></i>
                        <p class="text-[11px] font-bold text-slate-800">Tim Profesional</p>
                        <p class="text-[10px] text-slate-400 mt-0.5">Berpengalaman</p>
                    </div>
                    <div class="bg-white border border-stone-200 rounded-2xl p-4 text-center shadow-sm">
                        <i class="fa-solid fa-sliders text-gold-600 text-lg mb-2"></i>
                        <p class="text-[11px] font-bold text-slate-800">Bisa Custom</p>
                        <p class="text-[10px] text-slate-400 mt-0.5">Sesuai Kebutuhan</p>
                    </div>
                </div>
            </div>

            <div class="lg:col-span-6 bg-white rounded-[2rem] border border-stone-200 p-8 sm:p-10 shadow-sm">
                <span class="inline-block py-1 px-3 rounded-full bg-gold-50 border border-gold-100 text-[10px] font-bold uppercase tracking-widest text-gold-600">
                    Paket Wedding Pilihan
                </span>
                <h1 class="text-3xl sm:text-4xl font-serif font-bold text-slate-900 mt-3 leading-tight">
                    <?= html_escape($katalog->nama_paket) ?>
                </h1>

                <div class="mt-5 p-4 rounded-2xl bg-gold-50/70 border border-gold-100 flex items-baseline justify-between flex-wrap gap-2">
                    <span class="text-xs font-semibold uppercase tracking-wider text-slate-500">Harga Paket</span>
                    <p class="text-2xl sm:text-3xl font-bold text-gold-700 tabular-nums">
                        Rp <?= number_format($katalog->harga, 0, ',', '.') ?>
                    </p>
                </div>

                <?php if (!empty($summary_lines)): ?>
                <p class="text-sm text-slate-600 mt-6 leading-relaxed">
                    <?= nl2br(html_escape(implode("\n", $summary_lines))) ?>
                </p>
                <?php endif; ?>

                <?php if (!empty($features)): ?>
                <div class="mt-6 pt-6 border-t border-stone-100">
                    <h2 class="text-xs font-bold uppercase tracking-widest text-slate-900 mb-4 flex items-center gap-2">
                        <i class="fa-solid fa-sparkles text-gold-600"></i> Fasilitas Termasuk
                    </h2>
                    <ul class="space-y-3">
                        <?php foreach ($features as $feat): ?>
                        <li class="flex items-start gap-3 text-sm text-slate-700">
                            <span class="mt-0.5 w-5 h-5 rounded-full bg-gold-100 text-gold-700 flex items-center justify-center shrink-0">
                                <i class="fa-solid fa-check text-[10px]"></i>
                            </span>
                            <span class="leading-relaxed"><?= html_escape($feat) ?></span>
                        </li>
                        <?php endforeach; ?>
                    </ul>
                </div>
                <?php elseif (empty($summary_lines)): ?>
                <p class="text-sm text-slate-600 mt-6 leading-relaxed whitespace-pre-line"><?= html_escape($katalog->deskripsi) ?></p>
                <?php endif; ?>

                <div class="mt-8 pt-6 border-t border-stone-100 flex flex-col sm:flex-row gap-3">
                    <a href="<?= site_url('pesan/' . $katalog->id) ?>" class="flex-1 inline-flex items-center justify-center gap-2 px-6 py-4 rounded-2xl bg-slate-900 hover:bg-gold-600 text-white text-sm font-bold shadow-lg hover:shadow-gold-500/30 transition-all duration-300">
                        <i class="fa-solid fa-paper-plane"></i> Pesan Paket Ini
                    </a>
                    <a href="<?= site_url('kontak') ?>" class="inline-flex items-center justify-center gap-2 px-6 py-4 rounded-2xl bg-stone-50 border border-stone-200 hover:border-gold-400 hover:text-gold-600 text-slate-700 text-sm font-bold transition-all duration-300">
                        <i class="fa-solid fa-phone"></i> Konsultasi
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>
