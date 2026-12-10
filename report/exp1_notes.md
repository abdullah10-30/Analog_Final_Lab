# Experiment 1: Double Sideband (DSB) Modulation — Notes & Conclusions

## Simulation Parameters
* **Input Audio (`eric.wav`):** Original sampling frequency $F_s = 48\text{ kHz}$, duration $\approx 8.55\text{ s}$, peak filtered amplitude $\max(|m(t)|) \approx 0.20$.
* **Baseband Bandwidth:** $BW = 4\text{ kHz}$ (ideal brick-wall low-pass filter).
* **Carrier Frequency:** $F_c = 100\text{ kHz}$.
* **Simulation Sampling Rate:** $F_{s,\text{high}} = 5F_c = 500\text{ kHz}$ (upsampled by exact ratio $125/12$ and downsampled by $12/125$ for playback).
* **DSB-TC DC Bias:** $A_{dc} = 2\max(|m(t)|) \approx 0.40$, giving a modulation index of $\mu = 0.5$.

---

## 1. Audio Preprocessing & Ideal 4 kHz LPF (Steps 1–4)
* **Figures:** `01_original_spectrum.png`, `02_filtered_spectrum.png`, `03_filtered_time.png`.
* **Observations:**
  * The original speech spectrum spans up to roughly $\pm 11\text{ kHz}$ within the $\pm 24\text{ kHz}$ Nyquist range, with peak magnitude $\approx 1.39 \times 10^{-3}$.
  * Applying the ideal $4\text{ kHz}$ low-pass filter cleanly removes all frequency components outside $[-4, 4]\text{ kHz}$ while preserving the passband magnitude.
  * Playing back the filtered signal confirms that speech remains clear and intelligible with only minimal loss of high-frequency crispness, since most human voice energy resides below $4\text{ kHz}$.

---

## 2. DSB-SC vs. DSB-TC Spectra (Step 5)
* **Figures:** `04_dsb_sc_spectrum.png`, `05_dsb_tc_spectrum.png`.
* **Observations:**
  * **DSB-SC:** Multiplying $m(t)$ by $\cos(2\pi F_c t)$ shifts the baseband spectrum to $\pm 100\text{ kHz}$ (occupying $96\text{–}104\text{ kHz}$ on each side) and scales the spectral peak by half ($\approx 7.3 \times 10^{-4}$), matching $\frac{1}{2}[M(f - F_c) + M(f + F_c)]$. No carrier impulse is present.
  * **DSB-TC:** Adding $A_{dc} = 2\max(|m(t)|)$ before modulation produces two large carrier impulses at $\pm 100\text{ kHz}$ with height $\frac{A_{dc}}{2} \approx 0.19\text{–}0.20$. Because these carrier spikes are roughly $270\times$ taller than the sidebands on a linear scale, the sidebands appear tiny at the base—directly illustrating DSB-TC's lower power efficiency compared to DSB-SC.

---

## 3. Envelope Detection of DSB-SC vs. DSB-TC (Steps 6–7)
* **Figures:** `06_dsb_sc_ed_time.png`, `07_dsb_tc_ed_time.png`.
* **Observations:**
  * **DSB-SC:** The envelope detector (`abs(hilbert(s_sc))`) fails to recover $m(t)$. Because DSB-SC undergoes a $180^\circ$ carrier phase reversal whenever $m(t)$ crosses zero, the envelope detector outputs the full-wave rectified magnitude $|m(t)| \ge 0$. The resulting waveform stays strictly non-negative and the played audio is heavily distorted.
  * **DSB-TC:** Because $A_{dc} + m(t) > 0$ at all times ($\mu = 0.5 \le 1$), there are no phase reversals. After subtracting the DC bias, the recovered time waveform matches `03_filtered_time.png` in both shape and amplitude ($-0.20$ to $+0.20$), and the audio playback is clear.
  * **Conclusion:** An envelope detector can only be used with **DSB-TC** (with $\mu \le 1$); **DSB-SC** requires a coherent (synchronous) detector.

---

## 4. Coherent Detection of DSB-SC with AWGN (Step 8)
* **Figures:** `08_dsb_coh_snr0_*`, `09_dsb_coh_snr10_*`, `10_dsb_coh_snr30_*`.
* **Observations:**
  * **$\text{SNR} = 0\text{ dB}$:** Noticeable noise floor in the silence gaps of the time waveform ($\approx \pm 0.015$) and audible static hiss during playback, though speech remains intelligible.
  * **$\text{SNR} = 10\text{ dB}$:** Silence-gap noise amplitude drops by $\sqrt{10} \approx 3.16\times$ (to $\approx \pm 0.005$), yielding much cleaner audio with light background hiss.
  * **$\text{SNR} = 30\text{ dB}$:** Noise floor is visually flat and the recovered waveform, spectrum, and audio are virtually identical to the clean filtered message.
  * **Note on Processing Gain:** Because AWGN is added across the full $500\text{ kHz}$ simulation bandwidth while the receiver's ideal $4\text{ kHz}$ LPF keeps only $[-4, 4]\text{ kHz}$ ($8\text{ kHz}$ total), the filter rejects roughly $98\%$ of the out-of-band noise power ($\sim 18\text{ dB}$ effective SNR gain), which explains why the $0\text{ dB}$ case is still intelligible.

---

## 5. Coherent Detection with Frequency Error: $100.1\text{ kHz}$ (Step 9)
* **Figures:** `11_dsb_coh_freq_err_time.png`, `11_dsb_coh_freq_err_spectrum.png`.
* **Phenomenon Name:** **Beat effect** (or **beating**).
* **Observations:**
  * Demodulating with a local carrier at $F_{rx} = F_c + \Delta f$ ($\Delta f = 100\text{ Hz}$) multiplies the recovered message by a slow cosine envelope:
    $$r(t) = m(t)\cos(2\pi \Delta f t)$$
  * In the frequency domain, the spectrum splits into $\frac{1}{2}[M(f - 100\text{ Hz}) + M(f + 100\text{ Hz})]$, dropping the peak magnitude by roughly half ($\approx 7.1 \times 10^{-4}$ vs. $1.38 \times 10^{-3}$) and smearing low frequencies around $0\text{ Hz}$.
  * In the time domain, the signal amplitude periodically swells and cancels out, causing severe warbling/robotic distortion in playback.
  * **Measured RMSE vs. Original:** `[insert RMSE printed in MATLAB Command Window]`

---

## 6. Coherent Detection with Phase Error: $20^\circ$ (Step 10)
* **Figures:** `12_dsb_coh_phase_err_time.png`, `12_dsb_coh_phase_err_spectrum.png`.
* **Observations:**
  * Demodulating with a constant phase offset $\Delta\phi = 20^\circ$ yields:
    $$r(t) = m(t)\cos(20^\circ) \approx 0.9397\,m(t)$$
  * Unlike frequency error, a constant phase error introduces **no waveform or spectral distortion**—only a uniform amplitude attenuation of $\sim 6\%$ ($-0.54\text{ dB}$). The spectral peak drops from $1.38 \times 10^{-3}$ to $1.30 \times 10^{-3}$, and the time peak drops from $\approx 0.20$ to $\approx 0.185$.
  * Playback sounds clean and slightly quieter. However, if $\Delta\phi$ were to approach $90^\circ$, $\cos(\Delta\phi) \to 0$ and the recovered signal would vanish completely (the **quadrature null effect**).
  * **Measured RMSE vs. Original:** `[insert RMSE printed in MATLAB Command Window]`

---

## Key Conclusions
1. **Power Efficiency vs. Receiver Complexity:** DSB-SC is far more power-efficient than DSB-TC because no power is wasted transmitting the carrier, but it requires a complex coherent receiver with precise frequency and phase synchronization.
2. **Envelope Detection Limit:** Envelope detection is simple and inexpensive, but it only works for DSB-TC with $\mu \le 1$; applying it to DSB-SC produces $|m(t)|$ rectification distortion.
3. **Synchronization Sensitivity:** In coherent detection, even a small frequency mismatch ($0.1\text{ kHz}$, or $0.1\%$ of $F_c$) causes severe beating distortion, whereas a moderate constant phase error ($20^\circ$) only causes a minor, uniform amplitude loss.