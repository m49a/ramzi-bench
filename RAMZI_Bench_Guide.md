# RAMZI Bench — a guide to every control, number and plot

A reference for `index.html`, the interactive simulator for a
**ring-assisted Mach–Zehnder interferometer**: an MZI with an all-pass
microring resonator in one arm (or one in each arm, driven in opposition).

Run `./run_bench.sh`, or open `index.html` in any browser. There is no
build step. See `SETUP.md` for installation.

Everything the tool computes comes from closed-form expressions,
derived below. The default values are illustrative starting points.

---

## 1. The one equation everything comes from

### 1.1 What $t$ is

$t$ is the **complex field transmission** of the ring section: the ratio of the
optical field coming *out* of the bus waveguide to the field going *in*.

$$t(\phi) = \frac{E_{\text{out}}}{E_{\text{in}}} = \frac{r-\alpha e^{-j\phi}}{1-r\alpha e^{-j\phi}}$$

It is one complex number for each wavelength, and it carries **two** pieces of
information at once:

| | symbol | meaning |
|---|---|---|
| **magnitude** | $\lvert t\rvert$ | what fraction of the field survives. Power transmission is $T=\lvert t\rvert^{2}$. |
| **argument** | $\arg\ t$ | the phase the ring adds to the light, in radians. |

That second one is the entire point of the device. A ring in an MZI arm is not
being used as a filter — it is being used as a **phase shifter**, and $\arg\ t$
is the phase it shifts by. The magnitude $\lvert t\rvert$ is a parasitic we
would rather did not change at all.

Writing $t$ in polar form makes the split explicit:

$$t(\phi)=\lvert t(\phi)\rvert e^{j\ \arg\ t(\phi)}$$

### 1.2 The three parameters

| symbol | name | meaning |
|---|---|---|
| $r$ | self-coupling | the fraction of *field* that stays in the bus at the coupler. $r=1$ means the ring is not coupled at all. |
| $\kappa$ | cross-coupling | the fraction of field that crosses into the ring, $r^{2}+\kappa^{2}=1$ for a lossless coupler. |
| $\alpha$ | round-trip transmission | the fraction of field surviving one lap of the ring. $\alpha=1$ is a lossless ring. |
| $\phi$ | round-trip phase (**detuning**) | how far off resonance you are. $\phi=0$ is exactly on resonance. |

$\phi$ is set by the wavelength and by the ring's optical length:

$$\phi(\lambda)=\frac{2\pi n_{\text{eff}} L}{\lambda},\qquad L=2\pi R$$

so changing the wavelength, the radius, or the index all move you along the
same axis. Resonance happens whenever $\phi$ is a multiple of $2\pi$.

### 1.3 Power transmission

Taking $\lvert t\rvert^{2}$ gives the quantity a photodiode would see:

$$T(\phi)=\lvert t(\phi)\rvert^{2}=\frac{\alpha^{2}-2r\alpha\cos\phi+r^{2}}{1-2r\alpha\cos\phi+r^{2}\alpha^{2}}$$

Its extremes are on resonance and half-way between resonances:

$$T_{\min}=\left(\frac{\alpha-r}{1-r\alpha}\right)^{2},\qquad
T_{\max}=\left(\frac{\alpha+r}{1+r\alpha}\right)^{2}$$

> **Note the symmetry.** $T(\phi)$ is unchanged if you swap $r\leftrightarrow\alpha$.
> Two completely different rings — one where coupling beats loss, one where loss
> beats coupling — produce **identical power spectra**. No amount of measuring
> $\lvert t\rvert^{2}$ can tell them apart. Only the phase can. That is what
> §2 is about.

### 1.4 The three coupling regimes

Compare how fast light *leaves* the ring through the coupler against how fast
it is *lost* going round:

| regime | condition | what happens |
|---|---|---|
| **Under-coupled** | $r>\alpha$ | loss beats coupling. The ring never gives back what it took in. |
| **Critically coupled** | $r=\alpha$ | exact balance. Everything fed in is dissipated: $T_{\min}=0$. |
| **Over-coupled** | $r<\alpha$ | coupling beats loss. Light re-emerges into the bus. |

The banner at the top of the tool shows which one you are in, and the ring in
the schematic is coloured to match.

---

## 2. Reading the locus plot — the complex plane

This is the panel labelled **Locus of $t(\phi)$**, and it is the most
information-dense thing in the tool. It plots $t$ on the complex plane:
horizontal axis $\mathrm{Re}\ t$, vertical axis $\mathrm{Im}\ t$.
As $\phi$ sweeps through one free spectral range, the point $t(\phi)$ traces a
closed curve.

### 2.1 Why the curve is a circle

Write $w=e^{-j\phi}$. As $\phi$ runs over one period, $w$ runs once around the
unit circle. Then

$$t=\frac{r-\alpha w}{1-r\alpha w}$$

is a **Möbius transformation** of $w$. Möbius transformations map circles to
circles. So the image of the unit circle is another circle — always, for every
$r$ and $\alpha$.

Because $r$ and $\alpha$ are real, that circle is centred on the **real axis**.
Its two real-axis crossings are the on-resonance and anti-resonance points:

$$t(0)=\frac{r-\alpha}{1-r\alpha},\qquad t(\pi)=\frac{r+\alpha}{1+r\alpha}$$

from which the centre $x_c$ and radius $\rho$ follow:

$$x_c=\frac{t(0)+t(\pi)}{2}=\frac{r\left(1-\alpha^{2}\right)}{1-r^{2}\alpha^{2}},
\qquad
\rho=\frac{t(\pi)-t(0)}{2}=\frac{\alpha\left(1-r^{2}\right)}{1-r^{2}\alpha^{2}}$$

Sanity check: $x_c+\rho=(\alpha+r)/(1+r\alpha)=\sqrt{T_{\max}}$ and
$\lvert x_c-\rho\rvert=\lvert\alpha-r\rvert/(1-r\alpha)=\sqrt{T_{\min}}$ — the
closest and furthest the curve gets from the origin, as it must be.

### 2.2 How to read the phase off this plot

**The recipe.** Pick your detuning $\phi$. Find the corresponding point on the
circle. Then draw the vector **from the origin to that point** — this is the
teal arrow the tool draws for the current operating point.

- Its **length** is $\lvert t\rvert$, the amplitude transmission.
  Square it for power: $T=\lvert t\rvert^{2}$.
- Its **angle** from the positive real axis, measured counter-clockwise, is
  $\arg\ t$ — the phase the ring imposes.

$$\arg\ t=\mathrm{atan2}\big(\mathrm{Im}\ t,\ \mathrm{Re}\ t\big),
\qquad \lvert t\rvert=\sqrt{(\mathrm{Re}\ t)^{2}+(\mathrm{Im}\ t)^{2}}$$

Everything about the phase response is a statement about **how that arrow
swings** as $\phi$ advances. The origin is the pivot. This is why the origin —
drawn as a small cross — is the most important point on the plot, even though
nothing is ever plotted there.

> The tool's *Ring amplitude and phase* panel plots the **excess** phase
> $\psi(\phi)=\arg\ t(\phi)-\arg\ t(0)$, i.e. referenced to the on-resonance
> value, so the curve passes through zero at $\phi=0$. That is a constant
> offset only; the shape and the total swing are the same.

### 2.3 Why enclosing the origin means sweeping all phases

Here is the heart of it. The curve is closed: as $\phi$ goes once through a
free spectral range, the point returns to where it started. The question is
what the *arrow* did on the way round.

**Case 1 — the origin lies outside the circle** ($\rho<x_c$).

Draw the two tangent lines from the origin to the circle. Every point of the
circle lies inside the wedge between them. The arrow can therefore never point
outside that wedge: it swings up to one tangent, comes back, swings to the
other, and returns. Net rotation: **zero**. The phase wobbles and comes home.

The half-angle of that wedge is set by simple trigonometry — the tangent line,
the radius to the tangent point, and the line to the centre form a right
triangle with hypotenuse $x_c$ and opposite side $\rho$:

$$\boxed{\ \lvert\psi\rvert_{\max}=\arcsin\frac{\rho}{x_c}\ }$$

and since $\rho<x_c$ in this case, $\arcsin(\rho/x_c)<\pi/2$ **always**.

**Case 2 — the origin lies inside the circle** ($\rho>x_c$).

Now there are no tangent lines. Every ray from the origin, in every direction,
crosses the curve. So **every phase value between $-\pi$ and $\pi$ is
attained** — the arrow cannot avoid pointing in any given direction. And
because the curve is closed and simple with the origin inside, going once
around rotates the arrow by exactly one full turn:

$$\oint d\left(\arg\ t\right)=2\pi$$

This integer is the **winding number**. It is $1$ here and $0$ in Case 1, and
being an integer it is immune to small errors — which is why the tool reports
it.

**Case 3 — the origin lies on the circle** ($\rho=x_c$).

At exactly one detuning, $t=0$. There the arrow has zero length and no defined
direction: $\arg\ t$ jumps discontinuously by $\pi$. This is critical coupling —
the phase does move by $\pi$, but only at the one wavelength where no light
comes out at all.

### 2.4 Which case am I in?

Substituting the closed forms, the origin is enclosed when $\rho>x_c$:

$$\alpha\left(1-r^{2}\right)>r\left(1-\alpha^{2}\right)
\quad\Longleftrightarrow\quad
(\alpha-r)(1+r\alpha)>0
\quad\Longleftrightarrow\quad
\boxed{\ \alpha>r\ }$$

since $1+r\alpha>0$ always. So:

$$\text{origin enclosed}\iff \alpha>r\iff\textbf{over-coupled}$$

The geometric statement and the physical one are the same statement. That is
the whole argument for over-coupling, and you can watch it happen: drag the
$r$ slider and see the circle swallow the origin.

### 2.5 Why the phase slope peaks on resonance

The arrow's angular speed is

$$\frac{d\psi}{d\phi}
=\frac{\text{component of the point's velocity perpendicular to the arrow}}{\lvert t\rvert}$$

The denominator is the arrow's length. On resonance the point is at its
*closest approach* to the origin, so $\lvert t\rvert$ is at its minimum and the
angular speed is at its maximum. In closed form:

$$\left.\frac{d\psi}{d\phi}\right|_{\phi=0}
=\frac{\alpha}{r-\alpha}-\frac{r\alpha}{1-r\alpha}$$

This is the **phase enhancement** — how much more phase you get per unit of
applied detuning than a plain waveguide would give. It diverges as
$r\to\alpha$.

And there is the tension the whole design lives with: *the same geometry that
makes the arrow short (deep amplitude dip) makes it swing fast (steep phase)*.
You cannot have steep phase and flat amplitude from the same ring. Section 6.6
is where you trade them off.

---

## 3. The controls

### Topology

| control | rings | what it does |
|---|---|---|
| **Single ring** | **one** | One ring in the upper arm; the lower arm is a passive reference of amplitude $A$ and phase $\theta$. This is the classic RAMZI, and the tool's default. |
| **Push–pull** | **two** | A ring in **each** arm, driven to opposite detunings $+\phi$ and $-\phi$. |

> **If you see two rings in the schematic, you are in push–pull mode.** That is
> the two-ring variant, not a drawing error — click **Single ring** to go back
> to one.

Push–pull is the better circuit, at the cost of a second ring. Because $r$ and
$\alpha$ are real, $t(-\phi)=t^{*}(\phi)$, so the two arms carry
$\lvert A\rvert e^{\pm j\Psi}$ with the *same* magnitude. The output field is
then

$$E_{\text{bar}}=\tfrac{1}{2}\left(t(\phi)-t(-\phi)\right)=j\lvert t\rvert\sin\Psi,
\qquad \Psi\equiv\arg\ t(\phi)$$

which gives three exact results at once:

$$T_{\text{bar}}=\lvert t\rvert^{2}\sin^{2}\Psi,\qquad
T_{\text{cross}}=\lvert t\rvert^{2}\cos^{2}\Psi,\qquad
T_{\text{bar}}+T_{\text{cross}}=\lvert t\rvert^{2}$$

1. The arms are **always balanced**, so extinction is limited by how well the
   two rings match, not by ring loss.
2. The only loss is the ring's own.
3. $E_{\text{bar}}$ is $j$ times a *real* function, so the output phase never
   moves — the modulation is **chirp-free**.

For the single-ring case the arms differ in amplitude, so the null is
imperfect and the output chirps:

$$T_{\text{bar}}=\tfrac{1}{4}\left\lvert t(\phi)-A e^{j\theta}\right\rvert^{2},\qquad
T_{\text{cross}}=\tfrac{1}{4}\left\lvert t(\phi)+A e^{j\theta}\right\rvert^{2}$$

### Coupler & loss

| control | range | effect |
|---|---|---|
| **Self-coupling $r$** | 0.400 – 0.999 | The single most important knob. Everything below $\alpha$ is over-coupled, everything above is under-coupled. The hint line tells you where critical coupling currently sits. |
| **Propagation loss** | 0.2 – 100 dB/cm | Sets $\alpha$ through the waveguide loss. |

Loss in dB/cm converts to the field loss coefficient $g$ and then to $\alpha$:

$$g~[\mathrm{m^{-1}}]=\frac{\text{loss}~[\mathrm{dB/cm}]\times100}{20\log_{10}e},
\qquad \alpha=e^{-gL}$$

Because $\alpha$ depends on the *length*, changing the radius changes $\alpha$
too — a bigger ring is a lossier ring.

### Ring geometry

| control | effect |
|---|---|
| **Trim to $\lambda_0$ / Free-running** | Whether a resonance is held at $\lambda_0$ or allowed to slide. See below. |
| **Radius $R$** | Sets circumference $L=2\pi R$, hence FSR, $\alpha$, and round-trip time. |
| **Effective index $n_{\text{eff}}$** | Sets *where* the resonances land (free-running only). |
| **Group index $n_g$** | Sets the FSR and the round-trip time (and so the bandwidth). |

#### Where the comb actually sits

A round trip holds $n_{\text{eff}}L/\lambda_0$ wavelengths. Only the
**fractional** part matters — a whole extra wavelength just moves you to the
next longitudinal mode — and that fraction *is* the detuning at $\lambda_0$:

$$m=\mathrm{round}\left(\frac{n_{\text{eff}}L}{\lambda_0}\right),
\qquad
\text{frac}=\frac{n_{\text{eff}}L}{\lambda_0}-m,
\qquad
\phi(\lambda_0)=2\pi~\text{frac}$$

Both are shown in the readout strip as **Mode order $m$** and
**Resonance $\lambda$**.

| mode | behaviour | when to use |
|---|---|---|
| **Trim to $\lambda_0$** (default) | The offset is forced to zero, so a resonance sits exactly at $\lambda_0$ whatever the geometry. | Design work. Every real device is trimmed or thermally tuned onto its operating wavelength, and the whole $\phi_0$/enhancement analysis assumes you are parked on a resonance. |
| **Free-running** | The offset is kept, so radius and $n_{\text{eff}}$ slide the comb as they physically must. | Seeing how sensitive resonance placement is to geometry. |

Because $n_{\text{eff}}L/\lambda_0\approx95$ round trips for the default ring,
free-running mode is **extremely** sensitive: a 0.5 µm change of radius slides
the comb by roughly 4.8 orders, i.e. about 0.76 FSR. The radius and index
sliders use fine steps so this reads as a glide rather than an alias. That
sensitivity is not an artefact — it is exactly why rings need trimming.

> **Dispersion caveat.** The comb *spacing* uses $n_g$ while the mode *order*
> uses $n_{\text{eff}}$, and the two differ. So the resonance nearest
> $\lambda_0$ sits at $\lambda_0+\mathrm{FSR}\cdot\text{frac}$, **not** at
> $n_{\text{eff}}L/m$ — the latter is the dispersion-free answer and would
> disagree with the plotted FSR.

### Drive

| control | effect |
|---|---|
| **Ring detuning $\phi$** | The operating point — what a modulator actually varies. Every plot marks it with a vertical line. |
| **Reference arm $\lvert A\rvert$, $\theta$** | Single-ring only; hidden in push–pull because there is no passive arm. |

---

## 4. The readout strip

| readout | formula | meaning |
|---|---|---|
| $\alpha$ round-trip | $\alpha=e^{-gL}$ | field surviving one lap |
| $r/\alpha$ | — | **the regime indicator.** $<1$ over-coupled, $>1$ under-coupled |
| $\kappa^{2}$ power | $\kappa^{2}=1-r^{2}$ | power coupled into the ring per pass |
| $T_{\min}$ | $\left(\frac{\alpha-r}{1-r\alpha}\right)^{2}$ | on-resonance transmission — zero at critical coupling |
| FSR | $\Delta\lambda=\dfrac{\lambda^{2}}{n_g L}$ | spacing between resonances |
| Finesse | $\mathcal{F}=\dfrac{\pi\sqrt{r\alpha}}{1-r\alpha}$ | resonances per linewidth |
| Loaded $Q$ | $Q=2\pi f_0\tau_{ph}$ | sharpness of the resonance |
| Photon life | $\tau_{ph}=-\dfrac{\Delta t}{2\ln(r\alpha)}$ | how long light lingers, $\Delta t=n_gL/c$ |
| $f_{3dB}$ | $f_{3dB}=\dfrac{1}{2\pi\tau_{ph}}=\dfrac{\text{FSR}}{\mathcal{F}}$ | **photon-lifetime-limited modulation bandwidth** |
| $\phi_0$ | solve $\lvert\psi(\phi_0)\rvert=\pi/2$ | detuning that yields a full $\pi$ MZI swing |
| Enhancement | $E=\dfrac{\pi}{2\phi_0}$ | how much less drive than a plain MZI arm needs |
| Insertion loss | $\mathrm{IL}=-10\log_{10}T(\phi_0)$ | loss at the operating point |
| Extinction | $\mathrm{ER}=\left(\dfrac{1+\lvert t_0\rvert}{1-\lvert t_0\rvert}\right)^{2}$ | on/off ratio, $\lvert t_0\rvert=\sqrt{T(\phi_0)}$ |
| Group delay | $\tau_g=\left\lvert\dfrac{d\psi}{d\phi}\right\rvert\Delta t$ | slow-light delay |
| $\Delta n$ per arm | $\Delta n=\dfrac{\phi_0\lambda}{2\pi L}$ | index change the modulator must produce |

**When four of these read “—”.** If the ring is under-coupled, no $\phi_0$
exists — the phase never reaches $\pi/2$, so a $\pi$ swing is impossible at any
drive. $\phi_0$, enhancement, insertion loss and extinction are then genuinely
undefined rather than merely large, and the tool says so instead of printing a
number.

**Two relations worth internalising.**

$\mathrm{ER}$ depends on **nothing but** $\mathrm{IL}$. That turns the design
into a constrained optimum: pick an extinction spec and it fixes how close to
critical coupling you are allowed to sit. ER $\ge20$ dB means IL $\le1.74$ dB.

$E\cdot f_{3dB}$ is roughly constant — a gain–bandwidth product set by the
round-trip time alone. Every factor of enhancement costs a factor of
bandwidth.

---

## 5. The schematic

Redraws live. The two 3 dB couplers, the two arms, and the ring (or rings).
The ring is coloured by regime, the coupling point is marked in teal, and the
current $r$, $\kappa^{2}$ and $\alpha$ are printed beside it. In push–pull the
two rings are labelled $+\phi$ and $-\phi$ to show the opposite drive.

---

## 6. The plots

### 6.1 Ring amplitude and phase

$T(\phi)$ in grey against the left axis, excess phase $\psi(\phi)$ in the
regime colour against the right axis, over one FSR.

The green band marks $\pm\pi/2$ — **the phase must leave this band for a $\pi$
MZI swing to exist.** Watch an under-coupled ring fail to escape it. The
corner label gives the total swing in units of $\pi$: $2\pi$ when over-coupled,
less than $\pi$ when under-coupled.

### 6.2 Ring spectrum

The same ring against **real wavelength**, over three free spectral ranges,
with the accumulated phase.

This is what a swept-laser measurement of the bare ring would show. The FSR is
marked between two resonances and the FWHM on the central one:

$$\Delta\lambda_{\text{FWHM}}=\frac{\text{FSR}}{\mathcal{F}}$$

The phase trace is the same $2\pi$-per-resonance argument as §2.3, now visible
as a **staircase**: over-coupled, every resonance steps the phase by a full
$2\pi$, so three resonances accumulate $6\pi$. Under-coupled, the phase returns
to where it started at every resonance and the staircase flattens into a row of
small wobbles.

### 6.3 Locus of $t(\phi)$

Section 2 in full. The dotted circle is the unit circle (for scale), the cross
is the origin, and the teal arrow is the current operating point — length
$\lvert t\rvert$, angle $\arg\ t$. The caption states the winding number.

### 6.4 Modulator transfer

Bar and cross output against the applied ring phase, with a plain MZI on the
same drive axis for comparison. The shaded band is the useful drive range.

**Push–pull output is even in $\phi$.** Since $T_{\text{bar}}=\lvert t\rvert^{2}\sin^{2}\Psi$
depends only on $\lvert\phi\rvert$, the drive must be **unipolar**: $0\to\phi_0$.
A bipolar $\pm\phi_0$ drive would give ON–OFF–ON, i.e. a frequency doubler
rather than a modulator.

### 6.5 Spectrum

The assembled **device** — bar and cross ports against wavelength. Compare with
§6.2 to see what the interferometer does to the ring's response.

### 6.6 Amplitude vs phase modulation

How much of the response is parasitic AM rather than the PM you want:

$$\text{AM fraction}=\frac{\left\lvert d\ln\lvert t\rvert/d\phi\right\rvert}
{\left\lvert d\ln\lvert t\rvert/d\phi\right\rvert+\left\lvert d\psi/d\phi\right\rvert}$$

Zero is pure phase modulation. The dashed trace is $\lvert d\psi/d\phi\rvert$,
the enhancement, on the right axis. Under-coupled rings reach AM fraction 1 at
their phase extremum — pure amplitude modulation, no phase at all, exactly the
opposite of what the device needs.

### 6.7 Design sweep

Enhancement $E$ (log scale) and insertion loss against $r$, with critical
coupling marked and the current design as a dot. Both quantities diverge
together as $r\to\alpha$: **there is no free lunch at critical coupling.**

---

## 7. Presets

| button | what it sets |
|---|---|
| **Under-coupled** | $r$ above $\alpha$ — watch four readouts go to “—”. |
| **Critical** | $r=\alpha$ exactly. |
| **Over-coupled** | $r$ comfortably below $\alpha$. |
| **Sweet spot** | The largest $r$ still meeting ER $\ge20$ dB — the design rule. If the ring is too lossy to reach 20 dB, $r$ stops at 0.400. |
| **Design for 30 GHz** | Solves $f_{3dB}=30$ GHz for $r$: a bandwidth-first design. At high loss this can land under-coupled, where a $\pi$ swing is impossible. If loss alone keeps the bandwidth above 30 GHz, $r$ stops at 0.999. |

Presets set $r$ **relative to the current $\alpha$**, so they stay meaningful
whatever loss and radius you have dialled in, and they move $\phi$ to $\phi_0$
so you land on the operating point.

---

## 8. A five-minute walkthrough

1. Press **Sweet spot**. Note the locus circle contains the origin, and the
   phase staircase in the ring spectrum climbs $2\pi$ per resonance.
2. Drag $r$ slowly upward. Watch the circle shrink toward the origin, the
   amplitude dip deepen, and the phase slope steepen — all together.
3. Keep going until $r$ passes $\alpha$. The banner flips to **under-coupled**,
   the circle detaches from the origin, the staircase collapses into wobbles,
   and $\phi_0$, $E$, IL and ER all read “—”. The device has stopped being a
   modulator.
4. Press **Design for 30 GHz** and compare: much lower $Q$, far less
   enhancement, far more bandwidth, and *less* loss.
5. Switch to **Single ring** and vary $A$. The null stops being perfect — that
   is arm imbalance, and it is why push–pull is worth two rings.

---

## 9. Where the numbers come from

Everything is computed in your browser from the closed-form expressions above.
The code is in the `<script>` block of `index.html`, under the `physics`
heading.

To check it by hand, take $\alpha=0.98$ and $r=0.9027$. The formulas give
$\phi_0=0.1002$, $E=15.7\times$, IL $=1.74$ dB and ER $=20.0$ dB.
