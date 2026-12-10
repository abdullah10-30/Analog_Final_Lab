# Experiment 2: Single Sideband (SSB) Modulation — Notes & Conclusions

## Simulation Parameters

* **Input Audio (`eric.wav`):** Band-limited to $BW = 4\text{ kHz}$ at $F_s = 48\text{ kHz}$ (reusing the preprocessing pipeline from Experiment 1), with peak amplitude $\max(|m(t)|) \approx 0.20$.
* **Carrier Frequency:** $F_c = 100\text{ kHz}$.
* **Simulation Sampling Rate:** $F_{s,\text{high}} = 5F_c = 500\text{ kHz}$ (upsampled by $125/12$ and downsampled by $12/125$ for playback).
* **Target Sideband:** Lower Sideband (LSB), occupying $96\text{–}100\text{ kHz}$ (and $-100\text{ to }-96\text{ kHz}$).
* **SSB-TC DC Bias:** $A_{dc} = 2\max(|m(t)|) \approx 0.40$.

## 1. DSB-SC & Ideal SSB-SC (LSB) Generation (Steps 4–5)

* **Figures:** `01_dsb_sc_spectrum.png`, `02_ssb_ideal_lsb_spectrum.png`.
* **Observations:**
  * The DSB-SC signal occupies $96\text{–}104\text{ kHz}$ around $+100\text{ kHz}$ (and symmetrically around $-100\text{ kHz}$), requiring a transmission bandwidth of $2BW = 8\text{ kHz}$, with a spectral peak of $\approx 7.3 \times 10^{-4}$.
  * Applying an ideal bandpass filter over $[96, 100]\text{ kHz}$ completely eliminates the Upper Sideband (USB, $100\text{–}104\text{ kHz}$) with a sharp brick-wall cutoff right at $\pm 100\text{ kHz}$, cutting the required transmission bandwidth in half to $BW = 4\text{ kHz}$.

## 2. Coherent Detection of Ideal SSB-SC Without Noise (Step 6)

* **Figures:** `03_ssb_ideal_rx_time.png`, `03_ssb_ideal_rx_spectrum.png`.
* **Observations:**
  * Multiplying the ideal SSB-SC signal by $4\cos(2\pi F_c t)$ and passing it through an ideal $4\text{ kHz}$ low-pass filter restores the exact original baseband message. The factor of $4$ compensates for both the $\frac{1}{2}$ loss from discarding the USB and the $\frac{1}{2}$ factor from coherent mixing.
  * The recovered spectrum is strictly confined to $[-4, 4]\text{ kHz}$ with peak $\approx 1.38 \times 10^{-3}$, and the time-domain waveform matches the clean filtered audio ($\pm 0.20$) with clear playback and zero distortion.

## 3. Practical 4th-Order Butterworth Filter vs. Ideal Filter (Step 7)

* **Figures:** `04_ssb_butter_lsb_spectrum.png`, `05_ssb_butter_rx_time.png`, `05_ssb_butter_rx_spectrum.png`.
* **Observations:**
  * Using a practical 4th-order Butterworth low-pass filter with cutoff at $F_c = 100\text{ kHz}$ highlights a major practical disadvantage of SSB: because the $4\text{ kHz}$ sideband is only $4\%$ of the $100\text{ kHz}$ carrier frequency, the 4th-order roll-off is far too gradual to isolate the LSB cleanly.
  * At the $100\text{ kHz}$ cutoff, the Butterworth magnitude response drops by $-3\text{ dB}$ ($1/\sqrt{2} \approx 0.707$), reducing the spectral peak from $7.3 \times 10^{-4}$ to $\approx 5.2 \times 10^{-4}$, while substantial USB energy ($100\text{–}104\text{ kHz}$) leaks through the transition band.
  * During coherent demodulation with the $4\times$ SSB mixer gain, the leaked USB adds coherently to the LSB, scaling the recovered signal amplitude up by roughly $\sqrt{2}$ (time-domain peaks reach $\approx \pm 0.28$ instead of $\pm 0.20$, and the spectral peak rises to $\approx 1.95 \times 10^{-3}$).
  * **Conclusion:** Generating true SSB at high carrier frequencies with a simple low-order analog/IIR filter is impractical; real systems require high-$Q$ crystal/mechanical filters, multi-stage frequency translation, or the Hilbert/phasing method.

## 4. Ideal SSB-SC Coherent Detection with AWGN (Step 8)

* **Figures:** `06_ssb_snr0_*`, `07_ssb_snr10_*`, `08_ssb_snr30_*`.
* **Observations:**
  * **$\text{SNR} = 0\text{ dB}$:** Silence-gap noise sits at $\approx \pm 0.02$ with audible static hiss, though speech remains intelligible due to the $4\text{ kHz}$ post-detection LPF rejecting out-of-band noise across the $500\text{ kHz}$ simulation bandwidth.
  * **$\text{SNR} = 10\text{ dB}$:** Silence-gap noise drops by $\sqrt{10} \approx 3.16\times$ (to $\approx \pm 0.006$), giving much clearer audio with light background hiss.
  * **$\text{SNR} = 30\text{ dB}$:** Noise floor is visually flat and the recovered waveform, spectrum, and playback are indistinguishable from the noiseless ideal SSB-SC case.
  * **Comparison with DSB-SC:** At $0\text{ dB}$, the silence-gap noise ($\approx \pm 0.02$) is slightly higher ($\approx \sqrt{2}\times$) than in DSB-SC ($\approx \pm 0.015$) because no pre-detection bandpass filter was placed before the mixer to reject noise sitting in the empty USB band ($100\text{–}104\text{ kHz}$) prior to multiplying by $4\cos(2\pi F_c t)$.

## 5. Ideal SSB-TC & Envelope Detection Without Noise (Step 9)

* **Figures:** `09_ssb_tc_spectrum.png`, `09_ssb_tc_waveform.png`, `10_ssb_tc_ed_time.png`.
* **Observations:**
  * **Spectrum & Waveform:** Adding the carrier $A_{dc}\cos(2\pi F_c t)$ ($A_{dc} = 2\max(|m(t)|) \approx 0.40$) produces tall carrier impulses at $\pm 100\text{ kHz}$ with magnitude $\approx 0.19$ ($\approx A_{dc}/2$) that dwarf the single sideband on a linear scale. The $2\text{ ms}$ zoomed waveform (`09_ssb_tc_waveform.png`) shows the $100\text{ kHz}$ carrier with a strictly positive envelope oscillating around $0.40$ ($0.30\text{–}0.47$).
  * **Envelope Detection:** The envelope of an SSB-TC signal is given by:
    $$
    e(t) = \sqrt{\left(A_{dc} + \frac{1}{2}m(t)\right)^2 + \left(\frac{1}{2}\hat{m}(t)\right)^2}
    $$
    where $\hat{m}(t)$ is the Hilbert transform of $m(t)$.
  * Because $A_{dc} = 2\max(|m(t)|)$ is much larger than $\frac{1}{2}|m(t)|$ (an effective modulation ratio of $0.25$), the nonlinear quadrature distortion term $\frac{\hat{m}^2(t)}{8A_{dc}}$ remains very small. After subtracting $A_{dc}$, scaling by $2$, and removing the tiny residual DC offset, the recovered waveform (`10_ssb_tc_ed_time.png`) closely matches the original speech ($\pm 0.20$) and plays back cleanly.
  * **Trade-off:** Envelope detection of SSB-TC only stays low-distortion when the transmitted carrier is made very large relative to the sideband—which severely degrades power efficiency.

## Key Conclusions

1. **Bandwidth Efficiency:** Ideal SSB-SC cuts the transmission bandwidth in half ($BW = 4\text{ kHz}$ vs. $8\text{ kHz}$ for DSB) while achieving identical noiseless baseband recovery under coherent detection.
2. **Filter Implementation Disadvantage:** Isolating a single sideband at a high carrier frequency ($100\text{ kHz}$) requires an extremely sharp transition band; a practical 4th-order Butterworth LPF allows substantial USB leakage and introduces amplitude/phase distortion.
3. **SSB-TC Envelope Detection Trade-off:** Envelope detection can recover SSB-TC with low distortion only if a large carrier is transmitted ($A_{dc} \gg \frac{1}{2}|m(t)|$) to suppress quadrature Hilbert distortion, sacrificing power efficiency.