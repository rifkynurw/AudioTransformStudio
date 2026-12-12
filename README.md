# Audio Transform Studio (Android • Kotlin • Jetpack Compose • Offline DSP)

Aplikasi pengolahan audio Android 100% offline dengan arsitektur pemrosesan floating-point 32-bit dan UI Material 3.

## Fitur Utama
1. **Import Audio**: WAV (8/16/24/32-bit PCM & IEEE Float), MP3, dan FLAC via Android SAF / MediaCodec.
2. **Audio Player & Preview**: Play, Pause, Stop, Seek via waveform interaktif, serta toggle A/B (Original vs. Processed).
3. **Waveform Visualization**: Visualisasi peak & RMS interaktif dengan playhead scrub.
4. **Pitch Shift**: `-12` hingga `+12` semitone (WSOLA + 4-point Catmull-Rom cubic resampling, durasi tetap terjaga).
5. **Tempo Time-Stretch**: `50%` – `150%` berbasis stereo phase-coherent WSOLA tanpa mengubah pitch.
6. **Equalizer 10-Band**: Filter bank biquad 64-bit (`31 Hz` – `16 kHz`, `±12 dB`) dengan kurva frekuensi real-time & preset.
7. **Reverb**: Algorithmic stereo Schroeder/Moorer reverb (8 comb + 4 allpass + pre-delay) dengan 6 preset.
8. **Stereo Width**: Mid/Side stereo spatial matrix (`0%` Mono – `100%` Normal – `200%` Ultra Wide).
9. **Chorus**: Stereo quadrature-LFO modulated delay line.
10. **Compressor**: Stereo-linked feed-forward dynamic range compressor dengan soft-knee, makeup gain & gain reduction meter.
11. **Output Gain & Normalize**: Gain `-18` s/d `+18 dB`, Peak Normalization, dan soft-knee safety limiter.
12. **Export Audio**: WAV PCM 16-bit (TPDF dithered), WAV PCM 24-bit, dan MP3 CBR (`128`–`320 kbps`).

## Cara Build APK (`AudioTransformStudio-debug.apk` & `AudioTransformStudio-release.apk`)

### Opsi A — Otomatis via GitHub Actions (Tanpa Install Android Studio)
1. Ekstrak `AudioTransformStudio-Source.zip` dan push ke repository GitHub Anda.
2. Workflow `.github/workflows/build-apk.yml` akan otomatis berjalan, menjalankan unit test DSP, dan mengompilasi:
   - `AudioTransformStudio-debug.apk`
   - `AudioTransformStudio-release.apk`
3. Unduh kedua file APK langsung dari tab **Actions -> Artifacts**.

### Opsi B — Build Lokal di Windows / Android Studio
1. Buka folder proyek di **Android Studio Ladybug / Meerkat+** (atau pastikan JDK 17 + Android SDK 35 + Gradle 8.9 terpasang).
2. Jalankan `build-apks.bat` (Windows) atau `bash build-apks.sh` (Linux/macOS).
3. Hasil APK siap instal akan tersimpan di folder `dist/`:
   - `dist/AudioTransformStudio-debug.apk`
   - `dist/AudioTransformStudio-release.apk`
