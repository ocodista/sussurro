# pt-BR accuracy and speed (synthetic TTS)

Measured 24 Dec 2026 on an M2 (16 GB) with the bundled whisper-cli (v1.8.4, Metal). Audio is macOS `say` (Luciana for pt-BR, Samantha for English), 16 kHz mono, 4-6 s per clip. Reproduce: `make build && benchmarks/ptbr/run.sh ~/path/ggml-small.bin pt`.

| Model | Language setting | pt-BR WER (5 clips) | English WER (2 clips) | Median seconds per clip |
|---|---|---|---|---|
| base | auto | 23.1% | 0.0% | 0.58 |
| base | pt | 7.7% | 0.0% | 0.59 |
| small | auto | 7.7% | 0.0% | 1.10 |
| small | pt | 7.7% | 0.0% | 0.60 |
| turbo-q5 | auto | 6.0% | 0.0% | 2.11 |
| turbo-q5 | pt | 6.0% | 0.0% | 1.60 |

Findings:

- Most remaining pt-BR "errors" are formatting, not mishearing: "doze por cento" becomes "12%", "três" becomes "3". WER counts these as wrong.
- With **Automatic** language, `base` heard one Portuguese clip as Romanian ("Arreu mi-au cum a echipi...", 85% WER). Forcing `pt` fixed it. Sussurro already defaults to Português when the Mac's preferred languages include pt.
- `small` with pt matches `base` accuracy here; `large-v3-turbo-q5_0` is the most accurate and still under ~2 s per clip.
- Synthetic speech is easier than real speech; treat this as a regression check, not a real-world accuracy number.
