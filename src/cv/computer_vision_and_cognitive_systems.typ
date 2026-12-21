#import "/templates/frontpage.typ": frontpage
#import "/templates/style.typ": style
#import "/templates/index.typ": index
#import "/templates/please_note.typ": please_note

#set text(font: "Google Sans", size: 12pt)

#set page(margin: 0cm)

#frontpage(
  title: "Computer Vision & Cognitive Systems",
  professors: "Prof. Ballan Lamberto",
  year: "2026/2027",
  background1: rgb(255, 209, 220),
  background2: rgb(177, 156, 217)
)

#show: style

#pagebreak()

#index()

#pagebreak()

#set page(numbering: "1")
#counter(page).update(1)

= Foundations: Images, Convolution, Filtering

*Course:* Computer Vision & Cognitive Systems (SCQ5109806) — University of Padova \
*Instructor:* Prof. Lamberto Ballan

== Introduction to Computer Vision
The core goal of computer vision is to bridge the semantic gap between *pixels* (a numerical grid seen by a computer) and *meaning* (what humans perceive).

== Image Representation and Color Spaces
Digital images are represented as discrete arrays of values:
- *Binary images:* A $p times q$ matrix where each pixel is `0` (Black) or `1` (White).
- *Grayscale images:* A 2D matrix representing intensity, typically in $[0, 255]$.
- *Color images:* Multi-channel arrays (e.g., three planes for R, G, B), each typically in $[0, 255]$.

#figure(
  image("asset/computer-vision-1.png", width: 80%),
  caption: [Comparison of binary, grayscale, and color (R, G, B) image representations.],
)

=== Color Spaces and Perception
Beyond *RGB* (or *sRGB*, which applies a non-linear *gamma correction*), other models encode color differently:
- *HSV (Hue, Saturation, Value):* Aligns more closely with human color perception than RGB.
- *Other models:* Lab, YCbCr, CMYK.
- *Color constancy:* Human perception depends on illumination and surrounding context; identical pixel values can look quite different depending on the scene.

#figure(
  image("asset/computer-vision-2.png", width: 35%),
  caption: [HSV color space model.],
)

== Sampling and Quantization
Digitizing a continuous image requires two steps:
1. *Sampling:* Discretizing spatial coordinates into a finite grid of pixels. Undersampling causes artifacts (aliasing). Spatial pixel density is measured as *resolution* (e.g., *dpi*, with $72 "dpi"$ commonly referenced for screens).
2. *Quantization:* Discretizing intensity/color values (e.g., integers in $[0, 255]$ for grayscale, or triples $[R, G, B]$ for color).

== Image Histograms
A *histogram* captures the global distribution of gray levels or RGB/BGR channel values across an image.
- Useful for quick summary statistics (mean, standard deviation, min/max, mode).
- *Limitations:* Discards spatial layout and is not robust to illumination changes (e.g., dark vs. reference exposure of the same scene).

#figure(
  image("asset/computer-vision-3.png", width: 55%),
  caption: [Example image and its corresponding intensity distribution histogram.],
)

== Images as Functions
Formally, a grayscale image is a function over a bounded rectangular domain:
$ f : [a, b] times [a, b] arrow [0, 255] $
where $f[n, m]$ gives the intensity at position $(n, m)$. A color image maps into $RR^3$:
$ f(n, m) = vec(r(n, m), g(n, m), b(n, m)) $

#figure(
  image("asset/computer-vision-4.png", width: 55%),
  caption: [3D surface view of a grayscale image as a function $f(n, m)$.],
)

== Linear Filters and Convolution
*Filtering* produces a new output image $g[n, m]$ from an input $f[n, m]$ via a system operator $cal(S)$:
$ g[n, m] = cal(S)\{f[n, m]\} $
Each output pixel is computed from a local neighborhood using weights specified by a *kernel* (or mask) $h$.

*Applications:* feature extraction (edges, corners, blobs), template matching, denoising (e.g., salt-and-pepper noise), super-resolution, and in-painting.

=== Moving Average (Box Filter)
Replaces each pixel with the average of its neighbors. For a $3 times 3$ window:
$ g[n, m] = 1/9 sum_(k=-1)^1 sum_(l=-1)^1 f[n - k, m - l] $
Kernel:
$ h = 1/9 mat(1, 1, 1; 1, 1, 1; 1, 1, 1) $
Produces a *smoothing* (blurring) effect that suppresses sharp features; larger kernels (e.g., $7 times 7$) increase smoothing.

=== Gaussian Filter
Weights closer neighbors more heavily using a discrete approximation of a 2D Gaussian:
$ h(u, v) = 1/(2 pi sigma^2) e^(-(u^2 + v^2)/sigma^2) $
Example $3 times 3$ approximation:
$ H = 1/16 mat(1, 2, 1; 2, 4, 2; 1, 2, 1) $
Key parameters:
- *Kernel size:* Spatial extent of the mask.
- *Scale / standard deviation $sigma$:* Controls the width of the Gaussian and the amount of smoothing.

*General smoothing filter properties:*
- Non-negative / positive weights.
- Weights sum to $1$ (constant regions remain unchanged).
- Act as *low-pass* filters (remove high-frequency components).

#figure(
  image("asset/computer-vision-5.png", width: 60%),
  caption: [Smoothing results across kernel sizes and Gaussian scale $sigma$.],
)

=== Finite Support and Boundary Handling
For finite-support inputs ($N_1 times M_1$) and kernels ($N_2 times M_2$):
1. *Output shape:*
   - `full`: $(N_1 + N_2 - 1) times (M_1 + M_2 - 1)$
   - `same`: $N_1 times M_1$
   - `valid`: difference of dimensions (only positions where the kernel fits completely inside $f$)
2. *Boundary padding:* *Zero-padding*, *edge value replication*, or *mirror extension*.

=== Convolution vs. Cross-Correlation
For discrete real-valued 2D signals, they differ only by flipping the kernel:
- *Cross-correlation:*
  $ (f star h)[n, m] = sum_(k, l) f[k, l] h[n + k, m + l] $
- *Convolution* (flip $h$ vertically and horizontally, then cross-correlate):
  $ (f * h)[n, m] = sum_(k, l) f[k, l] h[n - k, m - l] $
*(Symmetric kernels—such as box and Gaussian filters—yield identical results under both operations.)*

#figure(
  image("asset/computer-vision-6.png", width: 70%),
  caption: [2D convolution: kernel reversal followed by sliding-window accumulation.],
)

#pagebreak()

= Foundations: Image Filtering, Edges

== Properties of 2D Convolution
Linear filtering via 2D convolution $(f * h)[n, m] = sum_(k, l) f[k, l] h[n - k, m - l]$ satisfies several properties:

- *Commutative:* $f * g = g * f$

- *Associative:* $(f * g) * h = f * (g * h)$

- *Homogeneity:* $k f * g = f * k g = k (f * g)$ for any scalar $k$

- *Distributive (Superposition):* $f * (g + h) = (f * g) + (f * h)$

- *Shift-invariant:* The operator behaves identically across the entire image; the output depends solely on the local neighborhood pattern, not on its spatial position.

- *Separability:* A 2D separable kernel can be factored into two 1D filters (convolving rows first, then columns). For example, the $3 times 3$ box filter factors as:

  $ 1/9 mat(1, 1, 1; 1, 1, 1; 1, 1, 1) = 1/3 vec(1, 1, 1) * 1/3 mat(1, 1, 1) $
  For a $W times H$ image and a $w times h$ kernel, separability reduces computational complexity from $O(W H w h)$ to $O(W H (w + h))$.

== Common Convolution Kernels & Image Sharpening

Different kernels produce distinct spatial transformations:

- *Identity filter:* Leaves the image unchanged:
  $ h_"id" = mat(0, 0, 0; 0, 1, 0; 0, 0, 0) $

- *Shift filter:* Translates the image (e.g., shifting right by 1 pixel):
  $ h_"shift" = mat(0, 0, 0; 0, 0, 1; 0, 0, 0) $

- *Unsharp Masking / Sharpening:* Subtracting a smoothed image from the original isolates high-frequency *details* ($f - f_"smooth"$). Adding a scaled version of these details back to the original sharpens the image ($f + alpha (f - f_"smooth")$). In a single $3 times 3$ kernel (which sums to $1$):

  $ h_"sharp" = mat(0, 0, 0; 0, 2, 0; 0, 0, 0) - 1/9 mat(1, 1, 1; 1, 1, 1; 1, 1, 1) $

#figure(
  image("asset/computer-vision-7.png", width: 80%),
  caption: [Image sharpening by extracting high-frequency details and adding them back to the original.],
)

== Introduction to Edges
An *edge* represents a rapid change (discontinuity) in the image intensity function. Edges encode most of the semantic and structural shape information in a much more compact form than raw pixels, allowing us to recognize objects and recover 3D scene geometry (such as vanishing points and lines). Biological vision studies (Hubel & Wiesel, 1960s) also show that simple cells in the mammalian visual cortex are specifically tuned to oriented edges.

=== Physical Causes of Edges
Edges in an image typically arise from four physical phenomena:

1. *Depth discontinuity:* Object boundaries against a background.

2. *Surface orientation discontinuity:* Changes in 3D surface normal / shape (e.g., corners of a building).

3. *Reflectance / surface color discontinuity:* Changes in material or surface markings.

4. *Illumination discontinuity:* Cast shadows or sudden lighting transitions.

#figure(
  image("asset/computer-vision-8.png", width: 60%),
  caption: [Physical origins of image edges: depth, surface orientation, reflectance, and illumination discontinuities.],
)

== Discrete Derivatives and Image Gradients
Because edges correspond to steep transitions in intensity, they appear as extrema (peaks or troughs) in the first derivative of the image intensity profile.

=== 1D Finite Differences
In discrete 1D signals, derivatives are approximated via finite differences using 1D convolution/correlation filters:
- *Backward difference:* $f'(x) = f(x) - f(x - 1)$, filter $mat(0, 1, -1)$
- *Forward difference:* $f'(x) = f(x) - f(x + 1)$, filter $mat(-1, 1, 0)$
- *Central difference:* $f'(x) = f(x + 1) - f(x - 1)$, filter $mat(1, 0, -1)$

=== 2D Image Gradient
For a 2D image $f(x, y)$, the *gradient vector* points in the direction of the steepest intensity increase:
$ nabla f(x, y) = vec((partial f) / (partial x), (partial f) / (partial y)) = vec(f_x, f_y) $
- *Gradient magnitude (edge strength):*
  $ norm(nabla f) = sqrt(((partial f) / (partial x))^2 + ((partial f) / (partial y))^2) $
- *Gradient direction (orientation):*
  $ theta = tan^(-1)(((partial f) / (partial y)) / ((partial f) / (partial x))) $

In 2D, horizontal and vertical derivatives can be combined with local smoothing (e.g., Prewitt-like filters):
$ h_y = 1/3 mat(1, 1, 1; 0, 0, 0; -1, -1, -1), quad h_x = 1/3 mat(-1, 0, 1; -1, 0, 1; -1, 0, 1) $

#figure(
  image("asset/computer-vision-9.png", width: 60%),
  caption: [Intensity profile along a scanline and corresponding first-derivative extrema at edges.],
)

== Noise and Derivative of Gaussian (DoG) Filters
Finite difference operators amplify high-frequency image noise: random pixel fluctuations produce large derivative spikes that obscure true edges.

=== Smoothing Before Differentiation
To suppress noise before computing gradients, we first convolve the noisy signal $f$ with a Gaussian smoothing kernel $g$, and then differentiate: $d / (d x) (f * g)$.

By the *derivative theorem of convolution*:
$ d / (d x) (f * g) = f * d / (d x) g $
This allows us to pre-compute the *Derivative of Gaussian (DoG)* filter ($partial G_sigma / partial x$ and $partial G_sigma / partial y$) and apply smoothing and differentiation in a single convolution pass. Like the 2D Gaussian itself, DoG filters are separable into 1D horizontal and vertical components.

#figure(
  image("asset/computer-vision-10.png", width: 65%),
  caption: [Derivative of Gaussian (DoG) filtering suppresses noise while preserving true edge peaks.],
)

=== Effect of Scale ($sigma$)
The standard deviation $sigma$ controls the spatial width (scale) of the Gaussian kernel:

- *Small $sigma$*: Detects fine-scale edges and small textures, but remains more sensitive to noise.

- *Large $sigma$*: Suppresses fine textures and noise, detecting only coarse, large-scale structures at the cost of blurring edge localization.

#pagebreak()

= Foundations: Keypoints and Local Visual Features

== Motivation and Keypoint Characteristics
Local visual features were the cornerstone of computer vision from the late 1990s to the early 2010s. While edges help extract structure and geometry, they are less robust to many transformations. Keypoints (interest points) are used for image alignment/panorama stitching, 3D reconstruction, motion tracking, robot navigation, indexing/retrieval, and object recognition.

Good keypoints satisfy four main properties:

- *Repeatability:* Detected reliably despite geometric and photometric transformations.

- *Salience:* Distinctive local appearance.

- *Compactness and efficiency:* Far fewer points than pixels.

- *Locality:* Occupy a small region, making them resilient to clutter and occlusion.

#figure(
  image("asset/computer-vision-11.png", width: 60%),
  caption: [Panorama stitching pipeline: keypoint extraction, feature matching, and image alignment.],
)

== Corner Detection and the Harris Detector
Locally, shifting a small window $W$ classifies image regions by intensity change:

- *Flat:* No change in any direction.

- *Edge:* No change along the edge direction; strong change perpendicular to it.

- *Corner:* Significant change in all directions.

The weighted window change function for shift $[u, v]$ is:
$ E(u, v) = sum_(x, y) w(x, y) [I(x + u, y + v) - I(x, y)]^2 $
where $w(x, y)$ is a box window ($1$ inside, $0$ outside) or a Gaussian window. Harris corners are invariant to *translation* and *rotation*, but *not* to *scale* (a fixed window may classify all points along a curved edge as edges, or miss the right support size under zoom).

== Scale-Invariant Detection and Blobs
To match regions across scale changes independently in each image, we evaluate a contrast-sensitive response across scales and pick a stable local maximum (characteristic scale).

=== Edge Detour: First vs. Second Derivatives

- *First derivative (DoG):* Edges appear as extrema (peaks/troughs) of $f * (d / (d x) g)$.

- *Second derivative (Laplacian):* Edges appear as zero crossings of $f * ((d^2) / (d x^2) g)$.

=== Laplacian of Gaussian (LoG) and Difference of Gaussians (DoG)

For 2D blob detection, the circularly symmetric *Laplacian of Gaussian* is:
$ nabla^2 g = (partial^2 g) / (partial x^2) + (partial^2 g) / (partial y^2) $
Scale-normalized LoG uses $L = sigma^2 (G_(x x)(x, y, sigma) + G_(y y)(x, y, sigma))$. In SIFT, *Difference of Gaussians (DoG)* efficiently approximates LoG:
$ "DoG" = G(x, y, k sigma) - G(x, y, sigma), quad D(sigma) = (G(k sigma) - G(sigma)) * I $

Key scale-invariant detectors:

- *Harris-Laplacian:* Spatial local maxima of Harris corner response; scale maxima of Laplacian.

- *SIFT (Lowe):* 3D space-scale extrema of DoG (e.g., $2 times 3 times 3$ / 26-neighbor check).

#figure(
  image("asset/computer-vision-12.png", width: 85%),
  caption: [DoG scale-space construction and 3D neighborhood extrema selection for SIFT keypoints.],
)

== SIFT Descriptors and Image Matching
Normalization turns detected circular regions into comparable patches, leaving rotational ambiguity. A good descriptor is compact, fixed-dimensional, and invariant to translation, rotation, scale, and brightness changes.

=== Descriptor Formation
Given a keypoint and its scale $sigma$ from the blurred image $L(x, y, sigma)$:
1. Compute gradient magnitude and orientation:
   $ m(x, y) = sqrt((L(x + 1, y) - L(x - 1, y))^2 + (L(x, y + 1) - L(x, y - 1))^2) $
   $ theta(x, y) = "atan2"(L(x, y + 1) - L(x, y - 1), L(x + 1, y) - L(x - 1, y)) $
2. Build a local orientation histogram and pick the dominant peak as the keypoint orientation.
3. Rotate coordinates and gradient orientations relative to that peak for rotation invariance.
4. Accumulate an $8$-bin orientation histogram over a $4 times 4$ grid, yielding a $128$-dimensional vector ($8 times 4 times 4 = 128$).

#figure(
  image("asset/computer-vision-13.png", width: 60%),
  caption: [SIFT orientation normalization and 128-D descriptor construction over a $4 times 4$ grid.],
)

=== Matching and Geometric Verification
- *Descriptor matching:* Compare descriptors using Euclidean distance; Lowe's *nearest-neighbor distance ratio* (closest / second-closest) is far more reliable than raw distance alone.

- *End-to-end pipeline:* (1) Detect keypoints, (2) build descriptors, (3) match features, (4) align/fit transformation.

- *RANSAC (geometric verification):* Given $M$ tentative matches, repeatedly sample a minimal subset to estimate $(A, T)$, count compatible inliers, and return $(A^*, T^*)$ with the largest inlier set to reject outliers.

#pagebreak()



#pagebreak()