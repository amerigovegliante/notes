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

#outline(
  title: [List of Figures],
  target: figure.where(kind: image),
)

#pagebreak()

#outline(
  title: [List of Tables],
  target: figure.where(kind: table),
)

#pagebreak()

= Foundations: Images, Convolution, Filtering

== Introduction to Computer Vision
The core goal of computer vision is to bridge the semantic gap between *pixels* (a numerical grid seen by a computer) and *meaning* (what humans perceive).

== Image Representation and Color Spaces
Digital images are represented as discrete arrays of values:
- *Binary images:* A $p times q$ matrix where each pixel is `0` (Black) or `1` (White).
- *Grayscale images:* A 2D matrix representing intensity, typically in $[0, 255]$.
- *Color images:* Multi-channel arrays, each typically in $[0, 255]$.

#figure(
  image("asset/computer-vision-1.png", width: 80%),
  caption: [Comparison of binary, grayscale, and color (R, G, B) image representations.],
)

=== Color Spaces and Perception
Beyond *RGB* (or *sRGB*, which applies a non-linear *gamma correction*), other models encode color differently:
- *HSV (Hue, Saturation, Value):* Aligns more closely with human color perception than RGB.
- *Other models:* Lab, YCbCr, CMYK.
- *Color constancy:* Human perception depends on illumination and surrounding context, so identical pixel values can look quite different depending on the scene.

#figure(
  image("asset/computer-vision-2.png", width: 35%),
  caption: [HSV color space model.],
)

== Sampling and Quantization
Digitizing a continuous image requires two steps:
1. *Sampling:* Discretizing spatial coordinates into a finite grid of pixels. Undersampling causes artifacts (aliasing). Spatial pixel density is measured as *resolution*.
2. *Quantization:* Discretizing intensity/color values.

== Image Histograms
A *histogram* captures the global distribution of gray levels or RGB/BGR channel values across an image.
- Useful for quick summary statistics (mean, standard deviation, min/max, mode).
- *Limitations:* Discards spatial layout and is not robust to illumination changes.

#figure(
  image("asset/computer-vision-3.png", width: 55%),
  caption: [Example image and its corresponding intensity distribution histogram.],
)

== Images as Functions
Formally, a grayscale image is a function over a bounded rectangular domain:
$ f : [a, b] times [c, d] arrow [0, 255] $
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

*Applications:* feature extraction (edges, corners, blobs), template matching, denoising, super-resolution, and in-painting.

=== Moving Average (Box Filter)
Replaces each pixel with the average of its neighbors. For a $3 times 3$ window:
$ g[n, m] = 1/9 sum_(k=-1)^1 sum_(l=-1)^1 f[n - k, m - l] $
Kernel:
$ h = 1/9 mat(1, 1, 1; 1, 1, 1; 1, 1, 1) $
Produces a *smoothing* (blurring) effect that suppresses sharp features. Larger kernels increase smoothing.

=== Gaussian Filter
Weights closer neighbors more heavily using a discrete approximation of a 2D Gaussian:
$ h(u, v) = 1/(2 pi sigma^2) e^(-(u^2 + v^2)/(2 sigma^2)) $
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

=== Gaussian vs. Box Filter
Both are low-pass filters with non-negative weights that sum to $1$, and both are separable, so they give similar outputs.

#figure(
  table(
    columns: (1fr, 1.4fr, 1.4fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Aspect*], [*Gaussian*], [*Box*],
    ),
    [*Weights*], [Decrease with the distance from the center], [All equal],
    [*Parameters*], [Kernel size and $sigma$], [Kernel size only],
    [*Isotropy*], [Same behavior in all directions], [Square support, favors the axes],
    [*Result*], [Smooth blur], [Can produce blocky artifacts],
  ),
  caption: [Comparison between two smoothing filters.]
)

=== Finite Support and Boundary Handling
For finite-support inputs ($N_1 times M_1$) and kernels ($N_2 times M_2$):
1. *Output shape:*
   - `full`: $(N_1 + N_2 - 1) times (M_1 + M_2 - 1)$
   - `same`: $N_1 times M_1$
   - `valid`: $(N_1 - N_2 + 1) times (M_1 - M_2 + 1)$ (only positions where the kernel fits completely inside $f$)
2. *Boundary padding:* *Zero-padding*, *edge value replication*, or *mirror extension*.

=== Convolution vs. Cross-Correlation
For discrete real-valued 2D signals, they differ only by flipping the kernel:
- *Cross-correlation:*
  $ (f * h)[n, m] = sum_(k, l) f[n + k, m + l] h[k, l] $
- *Convolution* (flip $h$ vertically and horizontally, then cross-correlate):
  $ (f * h)[n, m] = sum_(k, l) f[k, l] h[n - k, m - l] = sum_(k, l) f[n - k, m - l] h[k, l] $
*(Symmetric kernels such as box and Gaussian filters yield identical results under both operations.)*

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

- *Shift-invariant:* The operator behaves identically across the entire image and the output depends solely on the local neighborhood pattern, not on its spatial position.

- *Separability:* A 2D separable kernel can be factored into two 1D filters (convolving rows first, then columns). For example, the $3 times 3$ box filter factors as:

  $ 1/9 mat(1, 1, 1; 1, 1, 1; 1, 1, 1) = 1/3 vec(1, 1, 1) * 1/3 mat(1, 1, 1) $
  For a $W times H$ image and a $w times h$ kernel, separability reduces computational complexity from $O(W H w h)$ to $O(W H (w + h))$.

== Common Convolution Kernels & Image Sharpening

Different kernels produce distinct spatial transformations:

- *Identity filter:* Leaves the image unchanged:
  $ h_"id" = mat(0, 0, 0; 0, 1, 0; 0, 0, 0) $

- *Shift filter:* Translates the image:
  $ h_"shift" = mat(0, 0, 0; 0, 0, 1; 0, 0, 0) $

  - *Shift by More Pixels:* The kernel must be large enough to contain the displacement. To shift the image *left by 2 pixels* we need $g[n, m] = f[n, m + 2]$, so the only non-zero weight is at offset $-2$ on the columns:
  $ h_"left 2" = mat(0, 0, 0, 0, 0; 0, 0, 0, 0, 0; 1, 0, 0, 0, 0; 0, 0, 0, 0, 0; 0, 0, 0, 0, 0) $
  This holds for *convolution*, which flips the kernel. With cross-correlation the $1$ would be on the opposite side.

- *Unsharp Masking / Sharpening:* Subtracting a smoothed image from the original isolates high-frequency *details* ($f - f_"smooth"$). Adding a scaled version of these details back to the original sharpens the image ($f + alpha (f - f_"smooth")$). In a single $3 times 3$ kernel (which sums to $1$):

  $ h_"sharp" = mat(0, 0, 0; 0, 2, 0; 0, 0, 0) - 1/9 mat(1, 1, 1; 1, 1, 1; 1, 1, 1) $

#figure(
  image("asset/computer-vision-7.png", width: 80%),
  caption: [Image sharpening by extracting high-frequency details and adding them back to the original.],
)

== Introduction to Edges
An *edge* represents a rapid change (discontinuity) in the image intensity function. Edges encode most of the semantic and structural shape information in a much more compact form than raw pixels, allowing us to recognize objects and recover 3D scene geometry (such as vanishing points and lines). Simple cells in the mammalian visual cortex are also specifically tuned to oriented edges.

=== Physical Causes of Edges
Edges in an image typically arise from four physical phenomena:

1. *Depth discontinuity:* Object boundaries against a background.

2. *Surface orientation discontinuity:* Changes in 3D surface normal / shape.

3. *Reflectance / surface color discontinuity:* Changes in material or surface markings.

4. *Illumination discontinuity:* Cast shadows or sudden lighting transitions.

#figure(
  image("asset/computer-vision-8.png", width: 60%),
  caption: [Physical origins of image edges: depth, surface orientation, reflectance, and illumination discontinuities.],
)

== Discrete Derivatives and Image Gradients
Because edges correspond to steep transitions in intensity, they appear as extrema (peaks or troughs) in the first derivative of the image intensity profile.

=== 1D Finite Differences
In discrete 1D signals, derivatives are approximated via finite differences using 1D convolution filters (the kernel is flipped, so its left value multiplies $f(x + 1)$):
- *Backward difference:* $f'(x) = f(x) - f(x - 1)$, filter $mat(0, 1, -1)$
- *Forward difference:* $f'(x) = f(x + 1) - f(x)$, filter $mat(1, -1, 0)$
- *Central difference:* $f'(x) = f(x + 1) - f(x - 1)$, filter $mat(1, 0, -1)$ (up to a factor $1\/2$)

=== 2D Image Gradient
For a 2D image $f(x, y)$, the *gradient vector* points in the direction of the steepest intensity increase:
$ nabla f(x, y) = vec((partial f) / (partial x), (partial f) / (partial y)) = vec(f_x, f_y) $
- *Gradient magnitude (edge strength):*
  $ norm(nabla f) = sqrt(((partial f) / (partial x))^2 + ((partial f) / (partial y))^2) $
- *Gradient direction (orientation):*
  $ theta = tan^(-1)(((partial f) / (partial y)) / ((partial f) / (partial x))) $
  The gradient is *perpendicular* to the edge.

In 2D, horizontal and vertical derivatives can be combined with local smoothing:
$ h_y = 1/3 mat(1, 1, 1; 0, 0, 0; -1, -1, -1), quad h_x = 1/3 mat(1, 0, -1; 1, 0, -1; 1, 0, -1) $
Both are written for convolution, though with cross-correlation the signs are inverted.

#figure(
  image("asset/computer-vision-9.png", width: 60%),
  caption: [Intensity profile along a scanline and corresponding first-derivative extrema at edges.],
)

=== Sobel Filter
The *Sobel* filter computes a derivative in one direction and smooths in the other one, giving more weight to the central pixels:
$ h_x = mat(1, 0, -1; 2, 0, -2; 1, 0, -1), quad h_y = mat(1, 2, 1; 0, 0, 0; -1, -2, -1) $

It is *separable* into two 1D filters:
$ mat(1, 0, -1; 2, 0, -2; 1, 0, -1) = vec(1, 2, 1) * mat(1, 0, -1) $

- *$vec(1, 2, 1)$ (vertical):* A small Gaussian-like filter that reduces noise along the edge.

- *$mat(1, 0, -1)$ (horizontal):* The central difference, which measures the intensity change across the edge.

So $h_x$ responds to *vertical edges* and $h_y$ to *horizontal edges*. The weights sum to $0$, therefore the response is zero in constant regions. The only difference from Prewitt is the smoothing part, which there is a box filter $vec(1, 1, 1)$.

=== A Simple Edge Detector
+ Smooth the image with a Gaussian to reduce noise.

+ Compute $f_x$ and $f_y$ with the Sobel filters.

+ Compute the gradient magnitude and orientation.

+ Keep the pixels whose magnitude is above a threshold.

- *Applications:* Finding object contours, segmentation, lane detection, document scanning, and recovering scene geometry. Oriented gradients are also the basis of descriptors such as SIFT.

- *Analogy with mammalian vision:* Simple cells in V1 respond to edges with a specific orientation in a small region of the visual field. Each of them behaves like an oriented derivative filter applied locally. The first layer of a CNN learns similar filters.

== Noise and Derivative of Gaussian Filters
Finite difference operators amplify high-frequency image noise: random pixel fluctuations produce large derivative spikes that obscure true edges.

=== Smoothing Before Differentiation
To suppress noise before computing gradients, we first convolve the noisy signal $f$ with a Gaussian smoothing kernel $g$, and then differentiate: $d / (d x) (f * g)$.

By the *derivative theorem of convolution*:
$ d / (d x) (f * g) = f * d / (d x) g $
This allows us to pre-compute the *derivative of Gaussian* filter ($(partial G_sigma) / (partial x)$ and $(partial G_sigma) / (partial y)$) and apply smoothing and differentiation in a single convolution pass. Like the 2D Gaussian itself, these filters are separable into 1D horizontal and vertical components.

#figure(
  image("asset/computer-vision-10.png", width: 65%),
  caption: [Derivative of Gaussian filtering suppresses noise while preserving true edge peaks.],
)

=== Effect of Scale $sigma$
The standard deviation $sigma$ controls the spatial width (scale) of the Gaussian kernel:

- *Small $sigma$*: Detects fine-scale edges and small textures, but remains more sensitive to noise.

- *Large $sigma$*: Suppresses fine textures and noise, detecting only coarse, large-scale structures at the cost of blurring edge localization.

#pagebreak()

= Foundations: Keypoints and Local Visual Features

== Motivation and Keypoint Characteristics
While edges help extract structure and geometry, they are less robust to many transformations. Keypoints (interest points) are used for image alignment/panorama stitching, 3D reconstruction, motion tracking, robot navigation, indexing/retrieval, and object recognition.

Good keypoints satisfy four main properties:

- *Repeatability:* Detected reliably despite geometric and photometric transformations.

- *Salience:* Distinctive local appearance.

- *Compactness and efficiency:* Far fewer points than pixels.

- *Locality:* Occupy a small region, making them resilient to clutter and occlusion.

#figure(
  image("asset/computer-vision-11.png", width: 80%),
  caption: [Panorama stitching pipeline: keypoint extraction, feature matching, and image alignment.],
)

== Corner Detection and the Harris Detector
Locally, shifting a small window $W$ classifies image regions by intensity change:

- *Flat:* No change in any direction.

- *Edge:* No change along the edge direction, but strong change perpendicular to it.

- *Corner:* Significant change in all directions.

The weighted window change function for shift $[u, v]$ is:
$ E(u, v) = sum_(x, y) w(x, y) [I(x + u, y + v) - I(x, y)]^2 $
where $w(x, y)$ is a box window ($1$ inside, $0$ outside) or a Gaussian window.

=== Second Moment Matrix
Computing $E$ for every shift is expensive. For small shifts, a first-order Taylor expansion gives
$ E(u, v) approx mat(u, v) M vec(u, v), quad M = sum_(x, y) w(x, y) mat(I_x^2, I_x I_y; I_x I_y, I_y^2) $
where $I_x$ and $I_y$ are the image derivatives. The *eigenvalues* $lambda_1, lambda_2$ of $M$ measure the change along the two principal directions:
- *Flat:* Both are small.
- *Edge:* One is much larger than the other.
- *Corner:* Both are large.

The *Harris response* avoids computing the eigenvalues explicitly:
$ R = det(M) - alpha (op("tr") M)^2 = lambda_1 lambda_2 - alpha (lambda_1 + lambda_2)^2, quad alpha in [0.04, 0.06] $
$R$ is large and positive at corners, negative on edges, and close to zero in flat regions. Corners are the points where $R$ exceeds a threshold and is a local maximum (*non-maximum suppression*).

=== Invariance
Harris corners follow the image under *translation* and *rotation*: rotating the image rotates the eigenvectors of $M$, but leaves its eigenvalues, and hence $R$, unchanged. They are *not* invariant to *scale*: when a corner is enlarged, a window of fixed size sees only a slightly curved edge.

== Scale-Invariant Detection and Blobs
To match regions across scale changes independently in each image, we evaluate a contrast-sensitive response across scales and pick a stable local maximum (characteristic scale).

=== Edge Detour: First vs. Second Derivatives

- *First derivative (derivative of Gaussian):* Edges appear as extrema (peaks/troughs) of $f * (d / (d x) g)$.

- *Second derivative (Laplacian):* Edges appear as zero crossings of $f * ((d^2) / (d x^2) g)$.

=== Laplacian of Gaussian (LoG) and Difference of Gaussians (DoG)

For 2D blob detection, the circularly symmetric *Laplacian of Gaussian* is:
$ nabla^2 g = (partial^2 g) / (partial x^2) + (partial^2 g) / (partial y^2) $

The response of the LoG decreases as $sigma$ grows, so to compare different scales it is multiplied by $sigma^2$ (*scale-normalized* LoG):
$ L = sigma^2 (G_(x x)(x, y, sigma) + G_(y y)(x, y, sigma)) $
For a circular blob of radius $r$, the response is maximal at $sigma = r \/ sqrt(2)$: the scale of the maximum gives the size of the blob.

In SIFT, *Difference of Gaussians (DoG)* efficiently approximates LoG:
$ "DoG" = G(x, y, k sigma) - G(x, y, sigma), quad D(sigma) = (G(k sigma) - G(sigma)) * I $
The approximation is $"DoG" approx (k - 1) sigma^2 nabla^2 G$. It is efficient because it only requires subtracting images that have already been blurred.

Key scale-invariant detectors:

- *Harris-Laplacian:* Detects interest points by locating spatial maxima of the Harris corner response and selecting their characteristic scale via local maxima of the Laplacian.

- *SIFT (Lowe):* 3D space-scale extrema of DoG (each point is compared with its 26 neighbors: 8 at the same scale and $9 + 9$ at the two adjacent scales).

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
   $ theta(x, y) = op("atan2")(L(x, y + 1) - L(x, y - 1), L(x + 1, y) - L(x - 1, y)) $
2. Build a local orientation histogram and pick the dominant peak as the keypoint orientation.
3. Rotate coordinates and gradient orientations relative to that peak for rotation invariance.
4. Accumulate an $8$-bin orientation histogram over a $4 times 4$ grid, yielding a $128$-dimensional vector ($8 times 4 times 4 = 128$).
5. Normalize the vector to unit length, for robustness to contrast changes. Brightness shifts are already canceled by the gradients.

#figure(
  image("asset/computer-vision-13.png", width: 60%),
  caption: [SIFT orientation normalization and 128-D descriptor construction over a $4 times 4$ grid.],
)

=== Matching and Geometric Verification
- *Descriptor matching:* Compare descriptors using Euclidean distance. Lowe's *nearest-neighbor distance ratio* (closest / second-closest) is far more reliable than the raw distance alone. A match is accepted only if the ratio is below a threshold. A ratio close to $1$ means that the two best candidates are almost equally similar, so the match is ambiguous.

- *End-to-end pipeline:*
  + _Detect keypoints._
  + _Build descriptors._
  + _Match features._
  + _Align/fit transformation._

- *RANSAC (geometric verification):* Given $M$ tentative matches, repeatedly sample a minimal subset to estimate the transformation $x' = A x + T$, count compatible inliers, and return $(A^*, T^*)$ with the largest inlier set to reject outliers.

#pagebreak()

= Introduction to Visual Recognition, Bag of Visual Words & Image Classification

== The Data-Driven Paradigm
Modern visual recognition is predominantly *data-driven*: rather than hand-crafting explicit rules for every category, one collects a labeled dataset, trains a statistical or Machine Learning classifier to map image representations to labels, and evaluates generalization on held-out images.

#figure(
  image("asset/computer-vision-15.png", width: 90%),
  caption: [End-to-end image classification pipeline combining a global image representation with a learned classifier.],
)

== Nearest Neighbor Classifiers and Raw-Pixel Baselines
At a high level, implementing image classification requires two core ingredients:

+ A *global image representation* (`img_feat: [C_1, ..., C_N]`) that summarizes an image into a comparable form.

+ A *comparison/learning procedure* that models classes or predicts labels.

The simplest possible baseline skips feature engineering altogether: resize all images to a uniform resolution, flatten or arrange their *raw pixels* into a vector/array, choose a distance metric, and apply *Nearest Neighbor* ($1$-NN) or *$k$-Nearest Neighbors* ($k$-NN).

=== Distance Metrics
For two images $I_1$ and $I_2$ compared pixel-by-pixel over indices $p$, the *Manhattan ($L_1$) distance* sums absolute differences:
$ d_(L_1)(I_1, I_2) = sum_p |I_1^p - I_2^p| $
Alternatively, the *Euclidean ($L_2$) distance* is the square root of the sum of squared differences:
$ d_(L_2)(I_1, I_2) = sqrt(sum_p (I_1^p - I_2^p)^2) $

=== Algorithmic Behavior and Complexity
A $1$-NN classifier "memorizes" the training pairs $(X_"tr", y_"tr")$ and predicts each test row by finding the minimum distance across all training examples:
#figure(
  table(
    columns: 2,
    [*Property*], [*Details*],
    [Training time], [$O(1)$ (just storing references/arrays).],
    [Prediction (test) time], [$O(N)$ per query across $N$ training examples, which is generally undesirable in production systems where fast inference matters far more than instant training.],
    [Sensitivity to outliers], [$1$-NN can be flipped by a single mislabeled or anomalous training point near the decision boundary.],
  ),
  caption: [Complexity and robustness properties of the $1$-Nearest Neighbor ($1$-NN) classifier.],
)

*$k$-NN* generalizes $1$-NN by taking a *majority vote* over the $k$ closest training points:
- *Small $k$:* High variance, remains sensitive to noise and isolated outliers.
- *Large $k$:* Higher bias, can overwhelm local class structure so that predictions collapse toward the most frequent class.
- *Data scale:* Denser sampling in feature space (more data) improves decision boundaries, though raw-pixel distances remain fragile to translation, occlusion, background clutter, and illumination shifts (as visible in CIFAR-10 nearest-neighbor retrievals where visually similar colors/textures can override semantics).

*Choosing the hyper-parameters:* $k$ and the distance metric are chosen on a *validation set* (or with cross-validation if data is scarce), never on the test set, which must be used only once for the final evaluation.

=== Three Levers for Improvement

To move beyond raw-pixel $k$-NN, we have three complementary directions:

1. Designing richer, more invariant *image representations*.

2. Using better *similarity/distance functions* between representations.

3. Adopting stronger *classifiers*.

== The Bag of (Visual) Words (BoW) Model

The *Bag of (Visual) Words* (or *Bag of Features*) model originates in *text categorization*, where a document is represented as an unordered collection (histogram) of word counts, discarding grammar and word order while preserving topical cues.

Applied to vision, an image is treated as a "document" composed of local *visual primitives* (patches/features). This intermediate representation works well for both category-level image/video classification and large-scale instance retrieval, though it intentionally sacrifices the *global spatial layout*: a face with eyes, nose, and mouth permuted would produce the same histogram.

#figure(
  image("asset/computer-vision-16.png", width: 90%),
  caption: [Conceptual analogy between text BoW and visual BoW: unordered local patches as visual primitives.],
)

=== Three-Stage Pipeline

1. *Feature Extraction (Sampling) and Description:* Extract local patches from a collection of images and compute descriptors (commonly 128-D SIFT). Two main sampling strategies are:

   - *Sparse keypoint detection:* Interest-point detectors focus on salient corners/blobs, reducing background dominance and improving repeatability.

   - *Dense sampling:* Grid or random sampling extracts descriptors uniformly across the image (including smooth or textured regions), often advantageous for scene classification and spatial pyramids.

2. *Codebook Formation and Image Representation:* Learn a *visual vocabulary* (codebook) of $K$ prototype descriptors, called *visual words* or *codevectors*, via unsupervised clustering on a representative training set. Each local descriptor is then *quantized* to the codebook to form a frequency histogram representing the image.

3. *Learning and Recognition:* Feed the resulting histograms (optionally normalized or weighted) into standard classifiers such as $k$-NN or Support Vector Machines (SVMs), or index them for large-scale retrieval and theme discovery.

=== Clustering, Vector Quantization, and Vocabulary Size

A standard codebook construction method is *k-means* (Lloyd's algorithm), which partitions descriptors to minimize the within-cluster sum of squared Euclidean distances:
$ D(X, M) = sum_k sum_(i in k) (x_i - m_k)^2 $
+ Initialize $K$ cluster centers.
+ Assign each descriptor to its nearest center.
+ Update each center as the mean of its assigned descriptors.
+ Repeat the last two steps until convergence.
The result is a local minimum that depends on the initialization.

*Vector quantization* maps a continuous descriptor vector to its nearest codevector index. In practice, one distinguishes:

- *Hard assignment:* Votes strictly for the single closest visual word (fast, but susceptible to boundary quantization noise).

- *Soft assignment:* Distributes weight across nearby visual words to smooth quantization boundaries.

Choosing the vocabulary size $K$ involves a classic bias-variance tradeoff:

- *Too small:* Codevectors are too generic to distinguish distinct local structures.

- *Too large:* Quantization artifacts, computational cost, and overfitting increase.
To scale quantization to large vocabularies, *vocabulary trees* (hierarchical clustering) accelerate nearest-codeword lookup.

#figure(
  image("asset/computer-vision-17.png", width: 75%),
  caption: [Codebook clustering, feature quantization (Voronoi partitioning), and visual-word frequency histogram.],
)

=== TF-IDF Weighting
Just as stopwords (`the`, `and`, `or`) carry less topical signal than domain terms in text, visual words that occur in nearly every image are less discriminative for matching or retrieval. *TF-IDF* addresses this by weighting histogram entries using *Inverse Document Frequency* (IDF):
$ "IDF"(j) = log ( "number of documents" / "number of documents in which j appears" ) $
Combined with term frequency (TF) in an image, the weight of word $j$ is $"TF"(j) dot "IDF"(j)$, so rare but informative visual words receive higher weight than ubiquitous background patches.

== Spatial Pyramids (Spatial Pyramid Matching)
Because standard BoW is globally orderless, two images with identical patch counts, yet completely implausible layouts, can appear similar. *Spatial pyramids* reintroduce coarse-to-fine geometric context while retaining invariance to small local deformations.

The method partitions the image into a hierarchy of spatial grids, computes a *locally orderless* BoW histogram inside each cell, and concatenates the histograms across levels into a spatially aware image representation. In a pyramid formulation, each successive refinement splits regions into finer sub-cells (quartering area per 2D subdivision), capturing both global composition and regional co-occurrence.

Empirical results reported on *Caltech-101* (30 training images per class) illustrate both the value of stronger local features and the gain from spatial hierarchy:

#figure(
  table(
    columns: 5,
    [*Level*], [*Weak features: Single-level*], [*Weak features: Pyramid*], [*Strong features (200): Single-level*], [*Strong features (200): Pyramid*],
    [0], [$15.5 ± 0.9$], [X], [$41.2 ± 1.2$], [X],
    [1], [$31.4 ± 1.2$], [$32.8 ± 1.3$], [$57.0 ± 0.8$], [$55.9 ± 0.9$],
    [2], [$47.2 ± 1.1$], [$49.3 ± 1.4$], [$63.6 ± 0.9$], [$64.6 ± 0.8$],
    [3], [$52.2 ± 0.8$], [$54.0 ± 1.1$], [$60.3 ± 0.9$], [$64.6 ± 0.7$],
  ),
  caption: [Classification accuracy (%) on Caltech-101 with single-level and pyramid representations.],
)

Notice that at finer levels with strong features, single-level partitioning can plateau or dip slightly (from 63.6 at level 2 to 60.3 at level 3), whereas the multi-level pyramid maintains peak accuracy (64.6) by combining coarse and fine evidence.

#pagebreak()

= From Handcrafted Features to Representation Learning

== Limits of the Handcrafted Pipeline
In the BoW pipeline, feature extraction, codebook formation, and pooling are designed by hand: only the last block, the classifier, is trained on labels. The representation is therefore not optimized for the task.

Spatial pyramids recover part of the layout, but at the cost of a larger descriptor. Level $l$ has $4^l$ cells, so with a vocabulary of $M$ words and levels $0, dots, L$ the concatenated vector has
$ M sum_(l=0)^L 4^l = M (4^(L+1) - 1)/3 $
entries. With $M = 200$ and $L = 2$ this gives $200 dot 21 = 4200$. Matches at finer levels receive higher weights, because they are more informative than matches anywhere in the image.

#figure(
  image("asset/computer-vision-18.png", width: 80%),
  caption: [Spatial pyramid: BoW histograms computed at three levels of spatial resolution.],
)

== Learning the Representation
The alternative is to learn the representation directly from the data together with the classifier, which is called *end-to-end learning*.

Deep learning can be summarized as learning *both the representation and the classifier* from data. In a ConvNet, the convolution + ReLU + pooling stages perform _feature learning_, and the final flatten + fully connected + softmax stages perform _classification_.

#figure(
  grid(
    rows: 2,
    gutter: 1em,
    image("asset/computer-vision-19a.png", width: 85%), // slide 7
    image("asset/computer-vision-19b.png", width: 85%), // slide 9
  ),
  caption: [Handcrafted pipeline versus ConvNet. In the first (top), only the classifier is trainable. In the second (bottom), the whole chain from pixels to label is trainable.],
)

== Biological Inspiration
The *ventral* (recognition, or "what") pathway of the visual cortex processes information in multiple stages: retina → LGN → V1 → V2 → V4 → PIT → AIT. Early areas respond to simple forms such as edges and corners, intermediate areas to groups of features, and AIT to high-level object descriptions such as faces. The parallel *dorsal* ("where") pathway handles motion and spatial relationships.

Processing is very fast: about 20–40 ms at the retina, 40–60 ms in V1, 80–100 ms in AIT, and 180–260 ms before a finger muscle responds. This leaves time for few processing steps, which suggests a largely feed-forward hierarchy.

#figure(
  image("asset/computer-vision-20.png", width: 80%),
  caption: [Stages of the visual cortex, with the "where" and "what" streams (left, Gallant & Van Essen) and approximate latencies along the ventral pathway (right, Simon Thorpe).],
)

== Representation Learning in Broader Terms
Learning representations is an open problem for several fields, each with its own questions:
- *Cognitive science:* How can a perceptual system build itself by looking at the external world? How much prior "structure" is needed?
- *Neuroscience:* Does the cortex run a single general learning algorithm or multiple simpler ones?
- *AI/ML:* What is the fundamental principle? What are the learning algorithm and the architecture?

A common answer is *hierarchy*: pixels → edges → parts → objects, where each level composes the features of the level below.

#figure(
  image("asset/computer-vision-21.png", width: 20%),
  caption: [Hierarchy of learned features, from pixels to edges, object parts and whole objects.],
)

== The Data: ImageNet and ILSVRC
Datasets drive progress in computer vision. *ImageNet* contains about 15M images in about 22K classes, in the order of 1K images per class, with annotations for classification and detection. Its classes are organized with *WordNet*, a lexical database of English in which nouns, verbs, adjectives and adverbs are grouped into sets of cognitive synonyms (_synsets_), each expressing a distinct concept.

The annual *ILSVRC* challenge uses a subset of *1.2M images and 1K classes*. Its metric is the *top-5 error*: a prediction is wrong only if the true label is not among the five highest-scoring classes. This tolerates images that contain several objects but carry a single label.

#figure(
  grid(
    rows: 2,
    gutter: 1em,
    image("asset/computer-vision-22a.png", width: 90%), // slide 80
    image("asset/computer-vision-22b.png", width: 90%), // slide 81
  ),
  caption: [ImageNet synsets organized through WordNet (top), and ILSVRC predictions with the five most probable classes per image (bottom).],
)

Moving from handcrafted features to CNNs, and then to deeper CNNs, steadily reduced this error: from 25.8% with the best shallow method to 16.4% with AlexNet (8 layers), 7.3% with VGG (19), 6.7% with GoogLeNet (22), and 3.5% with ResNet (152). The human reference is about 5.1%.

#figure(
  image("asset/computer-vision-23.png", width: 80%),
  caption: [Revolution of depth: ILSVRC top-5 error (bars) and number of layers (dashed line), 2010–2015.],
)

== Scale Drives Progress
Performance depends jointly on the *amount of data* and the *size of the model*. Traditional ML (logistic regression, SVM) improves with data and then plateaus. Small, medium and large neural networks plateau progressively later, so large models pay off only when enough data is available.

#figure(
  image("asset/computer-vision-25.png", width: 80%),
  caption: [Performance versus amount of data for traditional ML and for small, medium and large neural networks.],
)

Empirically, performance on vision tasks grows roughly *logarithmically* with the volume of training data, provided that model capacity grows too.

#pagebreak()

= Convolutional Neural Networks (CNNs)

== Overview of CNNs
CNNs assume that *inputs are images*, which lets us encode certain local properties into the architecture. A ConvNet is a sequence of layers, each transforming one *volume of activations* into another through a _differentiable_ function, from the input image to the final class scores. There are three main types of layers:
- *Fully Connected* (as in "regular" ANNs).
- *Convolutional*.
- *Pooling*.

A simple example is *LeNet-5*, designed for document recognition: input $32 times 32$ → C1: 6 maps $28 times 28$ → S2: $6 @ 14 times 14$ → C3: $16 @ 10 times 10$ → S4: $16 @ 5 times 5$ → C5: 120 → F6: 84 → output: 10.

#figure(
  image("asset/computer-vision-32.png", width: 100%),
  caption: [LeNet-5: alternating convolutions and subsampling, followed by fully connected layers.],
)

#figure(
  [], // slide 31 (also 41, 72) -> image("asset/computer-vision-33.png", width: 80%),
  caption: [Activations of a simple ConvNet: \[(CONV, RELU) × 2, POOL\] × 3 followed by FC, producing scores for car, truck, airplane, ship, horse.],
)

== Fully Connected Layer
A $32 times 32 times 3$ image is *stretched* into a $3072 times 1$ vector. With 10 outputs, the layer computes $W bold(x)$ with a $10 times 3072$ weight matrix. Each activation is one number: the dot product between a row of $W$ and the whole input (3072-dimensional). *Each neuron looks at the full input volume*, and the spatial structure is lost.

#figure(
  image("asset/computer-vision-34.png", width: 80%),
  caption: [Fully connected layer: the image is flattened to 3072 values and multiplied by a $10 times 3072$ weight matrix.],
)

== Convolutional Layer

=== From Fixed to Learned Kernels
A convolutional layer applies the same 2D convolution used for linear filtering. With a handcrafted kernel, such as the $3 times 3$ Gaussian, an isolated pixel of value $90$ surrounded by zeros becomes $90 dot 4 \/ 16 = 22.5$: noise is spread out and attenuated. *In a CNN the operation is the same, but the kernel values are learned.*

*Convolution or cross-correlation?* Deep learning libraries do not flip the kernel: they compute $sum_(k,l) f[n + k, m + l] h[k, l]$, i.e. a *cross-correlation*, and call it convolution. Since the weights are learned, the network simply learns the flipped kernel, so nothing changes in practice. It matters only when you load a handcrafted, non-symmetric kernel.

=== From Filters to Activation Maps
A convolutional layer *preserves the spatial structure* (height × width × depth). Take a $32 times 32 times 3$ image and a $5 times 5 times 3$ filter:
- We *convolve* the filter with the image, i.e. slide it over all spatial locations computing dot products.
- *Filters always extend the full depth* of the input volume (here 3).
- At each location the result is *one number*, $bold(w)^T bold(x) + b$, i.e. a $5 dot 5 dot 3 = 75$-dimensional dot product plus a bias.
- Sliding over all locations gives a $28 times 28 times 1$ *activation map*.

A second filter gives a second activation map. With *6 filters* of size $5 times 5$ we get 6 maps, stacked into a "new image" of size $28 times 28 times 6$. The depth of the output equals the *number of filters*.

#figure(
  image("asset/computer-vision-35.png", width: 80%),
  caption: [A $5 times 5 times 3$ filter slides over a $32 times 32 times 3$ image and produces one $28 times 28$ activation map.],
)

#figure(
  image("asset/computer-vision-36.png", width: 80%),
  caption: [Six filters produce six activation maps, stacked into a $28 times 28 times 6$ volume.],
)

A ConvNet is a sequence of such layers *interspersed with activation functions*. For instance, $32 times 32 times 3$ → (6 filters $5 times 5 times 3$, ReLU) → $28 times 28 times 6$ → (10 filters $5 times 5 times 6$, ReLU) → $24 times 24 times 10$ → … The filter depth in the second layer is 6, matching its input.

=== What the Filters Learn
Feature visualizations of a CNN trained on ImageNet (Zeiler & Fergus, 2013) show a hierarchy:
- *Low-level* features: oriented edges and color blobs.
- *Mid-level* features: textures, corners, circular patterns.
- *High-level* features: object parts and class-specific patterns, which feed the trainable classifier.

The rule *one filter ⇒ one activation map* is visible in the example with 32 filters of size $5 times 5$: a filter that looks like an oriented edge gives a map that is bright where the image has that edge.

#figure(
  image("asset/computer-vision-37.png", width: 80%),
  caption: [Low-, mid- and high-level features of a CNN trained on ImageNet.],
)

#figure(
  image("asset/computer-vision-38.png", width: 80%),
  caption: [32 learned $5 times 5$ filters and their activation maps for one input image.],
)

== Spatial Arrangement: Stride and Padding
Consider a $7 times 7$ input (spatially) and a $3 times 3$ filter:
- *Stride 1:* The filter fits in 5 positions per side → $5 times 5$ output.
- *Stride 2:* → $3 times 3$ output.
- *Stride 3:* *it does not fit*, since $(7 - 3)\/3 + 1 = 2.33$ is not an integer.
- *Stride 3 with a 1-pixel zero-padded border:* → $3 times 3$ output.

#figure(
  image("asset/computer-vision-39.png", width: 50%),
  caption: [A $3 times 3$ filter on a $7 times 7$ input: sliding with stride 1 and 2, and zero padding of the border.],
)

The output volume is controlled by three hyper-parameters: *depth* (number of filters), *stride* and *zero-padding*. For each spatial dimension:
$ W_"out" = (W - F + 2P)/S + 1 $
- $W$: input size
- $F$: filter size, commonly called the receptive field
- $S$: stride with which the filters are applied
- $P$: amount of zero padding on each border

Example: $W = 7, F = 3, S = 1, P = 0$ gives $(7 - 3 + 0)\/1 + 1 = 5$.

With $S = 1$, choosing $P = (F - 1)\/2$ *preserves the spatial size* ($P = 1$ for $F = 3$, $P = 2$ for $F = 5$).

Padding matters because a $32 times 32$ input convolved repeatedly with $5 times 5$ filters shrinks quickly: 32, 28, 24, … *Shrinking too fast is bad and does not work well*: it limits depth and under-uses the border pixels.

*What frameworks do when it does not fit:* PyTorch does not raise an error: it takes the floor, $floor((W - F + 2P)\/S) + 1$, and ignores the last rows and columns. The $7 times 7$, $F = 3$, $S = 3$ case returns a $2 times 2$ output. With _dilation_ $D$ (gaps between filter elements), replace $F$ with $D(F - 1) + 1$.

=== Worked Example: Output Size and Parameters
*Input* $32 times 32 times 3$, *layer* with 10 filters $5 times 5 (times 3)$, stride 1, pad 2.
- *Output:* $(32 - 5 + 2 dot 2)\/1 + 1 = 32$ spatially → $32 times 32 times 10$.
- *Parameters:* Each filter has $5 dot 5 dot 3 + 1 "(bias)" = 76$, so the layer has $76 dot 10 =$ *760*.

In general, a layer with $K$ filters on an input of depth $C$ has
$ "params" = (F dot F dot C + 1) dot K $
which *does not depend on the spatial size* of the input.

*Parameters are not computation:* Parameters are cheap in a conv layer, but every filter is evaluated at every location. The number of multiply–accumulate operations (MACs) is
$ "MACs" = (F dot F dot C) dot K dot H_"out" dot W_"out" $
In the example this is $75 dot 10 dot 32 dot 32 = 768,000$ MACs for only 760 parameters. This is why, in the architectures described later, computation concentrates in conv layers and parameters in FC layers.

=== Implementation
A conv layer applying 32 filters $5 times 5$ with ReLU to single-channel images:
```python
# Keras (channels last: [batch, height, width, channels])
keras.layers.Conv2D(32, kernel_size=5, padding="same", activation="relu")

# PyTorch (channels first: [batch, channels, height, width], the input depth is explicit)
nn.Sequential(nn.Conv2d(1, 32, kernel_size=5, padding=2), nn.ReLU())
```
Here `padding="same"` (or `padding=2`) keeps the spatial size unchanged.

== The Neuron View of Convolution
Each output value is computed by a neuron with *local connectivity*: it is the usual $bold(w)^T bold(x) + b$, but restricted to a small region of the input. An activation map is then a $28 times 28$ _sheet_ of neuron outputs where:
- Each neuron is connected to a small region of the input. A $5 times 5$ filter means a $5 times 5$ *receptive field*.
- All neurons in the sheet *share the same parameters*.

With 5 filters, the neurons form a $28 times 28 times 5$ volume: 5 different neurons all look at the *same region* of the input, each searching for a different feature.

#figure(
  image("asset/computer-vision-40.png", width: 80%),
  caption: [Neuron view of a conv layer: a neuron with local connectivity, and five neurons looking at the same input region.],
)

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: left,
    [], [*Fully connected*], [*Convolutional*],
    [Input], [Flattened vector], [Volume, structure preserved],
    [Connectivity], [Full input volume], [Local in space, full in depth],
    [Weights], [Different for each neuron], [Shared across spatial positions],
    [Input size], [Fixed], [Any (output size changes)],
    [Parameters for \ $32 times 32 times 3 -> 28 times 28 times 6$], [$3072 dot 4704 + 4704 approx$ *14.5M*], [$(75 + 1) dot 6 =$ *456*],
  ),
  caption: [Fully connected versus convolutional layer. The last row compares layers with the same input and output sizes.],
)

=== Receptive Field of Stacked Layers
The receptive field with respect to the _image_ grows with depth:
$ r_l = r_(l-1) + (F_l - 1) product_(i=1)^(l-1) S_i, quad r_0 = 1 $
Two $3 times 3$ layers with stride 1 see $5 times 5$ pixels, three see $7 times 7$. Stride and pooling make it grow faster, because every later step covers more pixels. This is how local filters end up recognizing whole objects.

== The Key Property: Inductive Bias
What is the key property (inductive bias) of a CNN? Following _Deep Learning_ (Goodfellow, Bengio, Courville, 2016):
- *Convolution → equivariance to translation*, a consequence of parameter sharing.
- *Pooling → approximate invariance to small translations* of the input.

=== Equivariance and Invariance
Let $T$ be a translation.
- *Equivariance:* $f(T(x)) = T(f(x))$. If the object moves, its activation moves by the same amount. This is useful for detection and segmentation, where position matters.
- *Invariance:* $f(T(x)) = f(x)$. The output does not change. This is useful for classification, where a cat is a cat anywhere.

Both hold only approximately in real networks: stride and pooling break exact equivariance (shifts smaller than the stride change the result), and so do border effects. CNNs are *not* naturally equivariant to rotation or scale, which is one reason for data augmentation.

An _inductive bias_ is an assumption built into the model. Locality and weight sharing help a CNN learn from less data. Vision Transformers have a much weaker bias of this kind and typically need more data or stronger pretraining to match CNNs.

== Pooling Layer
Pooling *reduces the spatial size* of the representation, and with it the amount of parameters and computation in the following layers. It operates over *each activation map independently*, so depth is unchanged: $224 times 224 times 64$ → $112 times 112 times 64$.

The most common strategy is *max pooling* with $F = 2$ and $S = 2$. Other functions, such as the average, can be used. *Overlapping pooling* uses $F = 3$, $S = 2$. Example with $2 times 2$ filters and stride 2:

$ mat(1, 1, 2, 4; 5, 6, 7, 8; 3, 2, 1, 0; 1, 2, 3, 4) quad -->^("max pool") quad mat(6, 8; 3, 4) $

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align: horizon,
    image("asset/computer-vision-41a.png", width: 100%), // slide 73
    image("asset/computer-vision-41b.png", width: 100%), // slide 74
  ),
  caption: [Pooling downsamples each activation map independently (left). Max pooling with $2 times 2$ filters and stride 2 (right).],
)

*Details on pooling:*
- The output size is $(W - F)\/S + 1$, and pooling has *no learnable parameters*.
- In backpropagation, max pooling routes the gradient only to the position that held the maximum. Average pooling distributes it equally.
- Pooling keeps _whether_ a feature is present and loses _exactly where_. Many recent networks downsample with *strided convolutions* instead, so that the downsampling is learned.

== Putting the Layers Together
ConvNets stack CONV, POOL and FC layers. A typical architecture looks like
#align(center)[`[(CONV, RELU) * N, POOL] * M, (FC, RELU) * K, SOFTMAX`]
where $N$ is usually up to about 5, $M$ is large and $0 <= K <= 2$. More recent architectures such as *GoogLeNet* (Inception) and *ResNet* challenge this paradigm.

=== CNNs vs. Traditional Neural Networks

#figure(
  table(
    columns: (1fr, 1.4fr, 1.4fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Aspect*], [*Traditional (fully connected)*], [*CNN*],
    ),
    [*Connections*], [Each neuron sees the whole input], [Each neuron sees a small region],
    [*Weights*], [All different], [Shared across positions],
    [*Parameters*], [Many, and they grow with the image size], [Few, independent of the image size],
    [*Spatial structure*], [Lost when flattening], [Preserved],
    [*Translation*], [Must be learned at each position], [Equivariant (convolution), partly invariant (pooling)],
    [*Suited to*], [Data without a grid structure], [Images and other grid data],
  ),
  caption: [Fully connected and convolutional networks.]
)

- *Cons of CNNs:* Many operations per parameter, many hyper-parameters to choose (filters, size, stride, padding), a need for large labeled datasets, and no built-in invariance to rotation or scale.

- *Activation function:* Without a non-linearity, a stack of convolutions would be equivalent to a single convolution. *ReLU*, $max(0, x)$, is the usual choice because it is cheap and does not saturate for positive inputs. Sigmoid and tanh saturate, and their gradients become very small.

#pagebreak()

= CNN Architectures

== AlexNet
#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    align: (left, left, left, right),
    [*Layer*], [*Output*], [*Configuration*], [*Parameters*],
    [INPUT], [$227 times 227 times 3$], [–], [0],
    [CONV1], [$55 times 55 times 96$], [96 filters $11 times 11$, stride 4, pad 0], [34,944],
    [MAX POOL1], [$27 times 27 times 96$], [$3 times 3$, stride 2], [0],
    [NORM1], [$27 times 27 times 96$], [normalization layer], [0],
    [CONV2], [$27 times 27 times 256$], [256 filters $5 times 5$, stride 1, pad 2], [614,656],
    [MAX POOL2], [$13 times 13 times 256$], [$3 times 3$, stride 2], [0],
    [NORM2], [$13 times 13 times 256$], [normalization layer], [0],
    [CONV3], [$13 times 13 times 384$], [384 filters $3 times 3$, stride 1, pad 1], [885,120],
    [CONV4], [$13 times 13 times 384$], [384 filters $3 times 3$, stride 1, pad 1], [1,327,488],
    [CONV5], [$13 times 13 times 256$], [256 filters $3 times 3$, stride 1, pad 1], [884,992],
    [MAX POOL3], [$6 times 6 times 256$], [$3 times 3$, stride 2], [0],
    [FC6], [4096], [4096 neurons], [37,752,832],
    [FC7], [4096], [4096 neurons], [16,781,312],
    [FC8], [1000], [1000 neurons (class scores)], [4,097,000],
  ),
  caption: [Simplified AlexNet. Parameters include biases and refer to the single-GPU version: about 62.4M in total, 94% of them in the FC layers.],
)

*Worked example (CONV1):*
- Output size: $(227 - 11)\/4 + 1 = 55$ → $55 times 55 times 96$.
- Parameters: $(11 dot 11 dot 3) dot 96 approx$ *35K* (34,848 weights, 34,944 with biases).

The network is split across 2 GPUs, with half the feature maps on each: CONV1 is actually $[55 times 55 times 48] times 2$.

#figure(
  image("asset/computer-vision-42.png", width: 90%),
  caption: [AlexNet, split across two GPUs.],
)

*Input size:* The original paper reports a $224 times 224$ input, but $(224 - 11)\/4 + 1$ is not an integer. The arithmetic works with *227*.

=== Key Ingredients of AlexNet
- *ReLU* instead of tanh: it does not saturate for positive inputs and converges much faster (about 6× in the authors' test).
- *Dropout* (probability 0.5) in FC6 and FC7. At training time each neuron is randomly switched off, which prevents co-adaptation and reduces overfitting. At test time all neurons are used, with rescaled outputs.
- *Data augmentation:* Crops, flips and PCA color jitter.
- *Overlapping pooling* and *local response normalization* (LRN, which helps little and is no longer used).
- *Training:* SGD with batch size 128, momentum 0.9, weight decay $5 dot 10^(-4)$, and an initial learning rate of 0.01, divided by 10 when validation error stopped improving.
- Splitting CONV2, CONV4 and CONV5 across GPUs is what we now call a *grouped convolution*. It lowers the total to about 61M parameters.

== VGGNet
*Main contribution:* Showing that the *depth* of the network is a critical component. In short, VGG has *smaller filters and deeper networks* than AlexNet. Its design is very regular:
- CONV layers: only $3 times 3$ filters, stride 1, pad 1 (spatial size preserved).
- POOL layers: $2 times 2$ max pooling, stride 2, no padding (spatial size halved).

VGG16 and VGG19 have 16 and 19 layers with weights. *Downside*: it is expensive to evaluate and uses much more memory and many more parameters (about 140M).

#figure(
  image("asset/computer-vision-43.png", width: 60%),
  caption: [AlexNet, VGG16 and VGG19 compared: small filters, deeper networks.],
)

=== Why Stack $3 times 3$ Filters?
Three stacked $3 times 3$ layers have the same $7 times 7$ receptive field as a single $7 times 7$ layer. With $C$ channels in and out:
- Three $3 times 3$ layers: $3 dot (3^2 C^2) = 27 C^2$ weights and *three* nonlinearities.
- One $7 times 7$ layer: $7^2 C^2 = 49 C^2$ weights and one nonlinearity.

The stack has 45% fewer parameters and is more expressive. Doubling the channels whenever the resolution is halved also keeps the cost per conv layer roughly constant across stages.

#figure(
  table(
    columns: (auto, auto, auto, 1fr, auto),
    align: (left, left, right, left, right),
    [*Layer*], [*Output*], [*Activations*], [*Weights (no biases)*], [*Count*],
    [INPUT], [$224 times 224 times 3$], [150K], [–], [0],
    [CONV3-64], [$224 times 224 times 64$], [3.2M], [$(3 dot 3 dot 3) dot 64$], [1,728],
    [CONV3-64], [$224 times 224 times 64$], [3.2M], [$(3 dot 3 dot 64) dot 64$], [36,864],
    [POOL2], [$112 times 112 times 64$], [800K], [–], [0],
    [CONV3-128], [$112 times 112 times 128$], [1.6M], [$(3 dot 3 dot 64) dot 128$], [73,728],
    [CONV3-128], [$112 times 112 times 128$], [1.6M], [$(3 dot 3 dot 128) dot 128$], [147,456],
    [POOL2], [$56 times 56 times 128$], [400K], [–], [0],
    [CONV3-256], [$56 times 56 times 256$], [800K], [$(3 dot 3 dot 128) dot 256$], [294,912],
    [CONV3-256 (×2)], [$56 times 56 times 256$], [800K each], [$(3 dot 3 dot 256) dot 256$], [589,824 each],
    [POOL2], [$28 times 28 times 256$], [200K], [–], [0],
    [CONV3-512], [$28 times 28 times 512$], [400K], [$(3 dot 3 dot 256) dot 512$], [1,179,648],
    [CONV3-512 (×2)], [$28 times 28 times 512$], [400K each], [$(3 dot 3 dot 512) dot 512$], [2,359,296 each],
    [POOL2], [$14 times 14 times 512$], [100K], [–], [0],
    [CONV3-512 (×3)], [$14 times 14 times 512$], [100K each], [$(3 dot 3 dot 512) dot 512$], [2,359,296 each],
    [POOL2], [$7 times 7 times 512$], [25K], [–], [0],
    [FC], [$1 times 1 times 4096$], [4096], [$7 dot 7 dot 512 dot 4096$], [*102,760,448*],
    [FC], [$1 times 1 times 4096$], [4096], [$4096 dot 4096$], [16,777,216],
    [FC], [$1 times 1 times 1000$], [1000], [$4096 dot 1000$], [4,096,000],
  ),
  caption: [VGG16 layer by layer. Total: about 138M parameters.],
)

In VGG, *most memory is in the early CONV layers* (large spatial maps) and *most parameters are in the late FC layers* (the first FC layer alone holds 74% of them). GoogLeNet and ResNet attack exactly these two points.

*Total memory:* The activations sum to about 15.2M values, i.e. $15.2"M" times 4 "bytes" approx 61 "MB"$ per image for the forward pass, and about twice that including the backward pass. (The lecture slides report $24"M" times 4 "bytes" approx 96 "MB"$, which does not match the sum of the rows.)

== GoogLeNet / Inception
GoogLeNet aims at *deeper networks with computational efficiency*: 22 layers, no large FC layers, the efficient _Inception_ module, and only *5M parameters*, 12× fewer than AlexNet.

#link("https://www.geeksforgeeks.org/deep-learning/difference-between-alexnet-and-googlenet/")[AlexNet vs GoogleNet]

=== Stem Network
At the start, the *stem* aggressively downsamples the input, because in VGG most of the computation was at the beginning.

#figure(
  table(
    columns: 9,
    align: (left, right, right, right, right, right, right, right, right),
    [*Layer*], [*Input*], [*Filters*], [*Kernel*], [*Stride / pad*], [*Output*], [*Mem. (KB)*], [*Params (K)*], [*MFLOP*],
    [conv], [$3 times 224^2$], [64], [7], [2 / 3], [$64 times 112^2$], [3136], [9], [118],
    [max-pool], [$64 times 112^2$], [–], [3], [2 / 1], [$64 times 56^2$], [784], [0], [2],
    [conv], [$64 times 56^2$], [64], [1], [1 / 0], [$64 times 56^2$], [784], [4], [13],
    [conv], [$64 times 56^2$], [192], [3], [1 / 1], [$192 times 56^2$], [2352], [111], [347],
    [max-pool], [$192 times 56^2$], [–], [3], [2 / 1], [$192 times 28^2$], [588], [0], [1],
  ),
  caption: [GoogLeNet stem: from 224 to 28 pixels per side in five layers.],
)

#figure(
  table(
    columns: 4,
    align: (left, right, right, right),
    [*From 224 to 28 pixels*], [*GoogLeNet*], [*VGG-16*], [*Ratio*],
    [Memory], [7.5 MB], [42.9 MB], [5.7×],
    [Parameters], [124K], [1.1M], [8.9×],
    [MFLOP], [418], [7485], [17.8×],
  ),
  caption: [Cost of the early layers in GoogLeNet and VGG-16 (values from the lecture).],
)

*Remarks on these values:*
- *GoogLeNet MFLOP:* The rows of the stem table sum to $481$, not $418$, so the ratio is about $15.6 times$.
- *VGG-16:* The parameters and MFLOP correspond to only two conv layers with 256 channels. Counting all three gives about 1.7M parameters, 9335 MFLOP, and 51 MB, which makes the gap even larger.
- *FLOP convention:* Here one FLOP is one multiply–accumulate operation. Some papers count multiplications and additions separately and report twice as much.

=== Inception Module
The key idea is to design a good *local topology*, a "network within a network", and then stack these modules on top of each other. Each module:
- Applies *parallel* operations to the same input: convolutions with multiple receptive fields ($1 times 1$, $3 times 3$, $5 times 5$) and a $3 times 3$ max pooling.
- *Concatenates* all outputs *depth-wise*, which requires equal spatial sizes (hence stride 1 and suitable padding).
- Uses *$1 times 1$ "bottleneck"* layers to reduce the channel dimension *before* the expensive $3 times 3$ and $5 times 5$ convolutions, and after the pooling. ResNet uses a similar trick.

#figure(
  image("asset/computer-vision-45.png", width: 80%),
  caption: [Inception module with $1 times 1$ bottleneck layers (highlighted) before the $3 times 3$ and $5 times 5$ convolutions and after the max pooling.],
)

=== $1 times 1$ Convolutions and Computational Savings
A $1 times 1$ convolution is a dot product *across channels* at each position, i.e. a small FC layer applied to every pixel. It mixes channels, changes their number and leaves the resolution unchanged.

Take the $5 times 5$ branch of the first Inception module, with input $28 times 28 times 192$ and 32 output maps:
- *Direct:* $28 dot 28 dot 32 dot (5 dot 5 dot 192) approx$ *120M* MACs.
- *Through 16 channels:* $28 dot 28 dot 16 dot 192 + 28 dot 28 dot 32 dot (5 dot 5 dot 16) approx 2.4"M" + 10.0"M" =$ *12.4M* MACs.

That is almost 10× less, with one extra nonlinearity. The $1 times 1$ layer after pooling is needed because pooling preserves depth: without it, the concatenated output would keep growing from module to module.

=== Global Average Pooling
There are *no large FC layers at the end*. *Global average pooling* (GAP) collapses the spatial dimensions, $7 times 7 times 1024 -> 1 times 1 times 1024$, and *one linear layer* produces the class scores.

#figure(
  table(
    columns: 5,
    align: (left, left, left, right, right),
    [*Network*], [*Layer*], [*Input → output*], [*Params (K)*], [*MFLOP*],
    [GoogLeNet], [avg-pool $7 times 7$], [$1024 times 7 times 7 -> 1024$], [0], [0],
    [GoogLeNet], [fc], [$1024 -> 1000$], [1,025], [1],
    [VGG-16], [flatten], [$512 times 7 times 7 -> 25088$], [0], [0],
    [VGG-16], [fc6], [$25088 -> 4096$], [102,760], [103],
    [VGG-16], [fc7], [$4096 -> 4096$], [16,777], [17],
    [VGG-16], [fc8], [$4096 -> 1000$], [4,096], [4],
  ),
  caption: [Final layers: about 1M parameters in GoogLeNet versus about 124M in VGG-16.],
)

*Other benefits of GAP:* GAP has no parameters, so it reduces overfitting. It also accepts any input resolution, because the vector length depends only on the number of channels. Finally, it links each channel to the class scores through a single weight, which is the basis of _Class Activation Maps_ (CAM), heatmaps showing which regions support a prediction.

=== Auxiliary Classifiers
Training with a loss only at the end of the network did not work well: the network is too deep and *gradients do not propagate cleanly*. GoogLeNet introduces a hack: *auxiliary classifiers* attached at intermediate points also try to classify the image and receive a loss. *With batch normalization this trick is no longer needed*.

#figure(
  [], // slide 106 -> image("asset/computer-vision-46.png", width: 80%),
  caption: [Position of the two auxiliary classifiers in GoogLeNet.],
)

In GoogLeNet the auxiliary losses are added with weight 0.3, and the auxiliary branches are discarded at test time.

=== Batch Normalization
*Batch normalization* (Ioffe & Szegedy, 2015) normalizes each channel over the mini-batch and then applies a learned scale and shift:
$ hat(x) = (x - mu_B) / sqrt(sigma_B^2 + epsilon), quad quad y = gamma hat(x) + beta $
It allows higher learning rates, makes training less sensitive to initialization and has a mild regularizing effect. It is usually placed between the convolution and the ReLU. *At test time* it uses running averages of mean and variance instead of batch statistics, so forgetting `model.eval()` in PyTorch is a classic bug. It works poorly with very small batches, where Layer or Group Normalization are preferred.

== ResNet

=== The Degradation Problem: Going Deeper is Challenging
A deeper model can *emulate* a shallower one: copy the layers of the shallower model and set the extra layers to the identity. Deeper models should therefore do *at least as well* as shallow ones. In practice, very deep plain networks did worse.
- *Hypothesis:* This is an *optimization problem*. Deeper models are harder to optimize, and in particular they do not learn the identity functions needed to emulate shallow models.
- *Solution:* Change the network so that learning identity functions with extra layers is easy.

*Degradation is not overfitting:* Plain networks with 20 and 56 layers have been traine on CIFAR-10. The 56-layer one had higher *test* error and also higher *training* error. Overfitting would show low training error, so the deeper model was failing to optimize. The plain networks used BatchNorm, so the authors argue that vanishing gradients are unlikely to be the cause.

=== Residual Blocks
A *plain block* must learn the desired mapping $H(bold(x))$ directly. A *residual block* adds an additive *shortcut* and learns only the difference from the input:
$ H(bold(x)) = F(bold(x)) + bold(x) $
If the weights of the conv layers in $F$ are set to 0, the whole block computes the *identity*. The final ReLU is applied after the addition.

#figure(
  image("asset/computer-vision-47.png", width: 80%),
  caption: ["Plain" block (left) and residual block with additive shortcut (right).],
)

*Why the shortcut helps the gradient:* Differentiating $H(bold(x)) = F(bold(x)) + bold(x)$ gives $partial H \/ partial bold(x) = partial F \/ partial bold(x) + I$. The identity term gives the gradient a direct path to earlier layers, even when the contribution of $F$ is small.

The addition requires equal shapes. When a block halves the resolution and doubles the channels, the shortcut uses a $1 times 1$ convolution with stride 2 (or zero-padding of the extra channels). Note the difference with Inception and DenseNet: ResNet *adds*, while they *concatenate*.

=== Full Architecture
A residual network is a stack of many residual blocks:
- *Regular design*, like VGG: each residual block has two $3 times 3$ conv layers.
- *Stages:* The first block of each stage halves the resolution (stride-2 conv) and doubles the number of channels.
- *Stem:* The same aggressive start as GoogLeNet, downsampling the input 4× before the residual blocks. It has a $7 times 7$ conv with 64 filters and stride 2 ($224 -> 112$, with 9K parameters and 118 MFLOP) and a $3 times 3$ max-pool with stride 2 ($112 -> 56$).
- *Global average pooling:* Like GoogLeNet, no big FC layers, only GAP and a single linear layer.

#figure(
  image("asset/computer-vision-48.png", width: 20%),
  caption: [ResNet: stem, stages of residual blocks, global average pooling and a single FC layer.],
)

=== Variants and Bottleneck Blocks
#figure(
  table(
    columns: 5,
    align: (left, left, left, right, right),
    [*Model*], [*Block*], [*Blocks per stage*], [*Params*], [*GMACs*],
    [ResNet-18], [basic], [2, 2, 2, 2], [11.7M], [1.8],
    [ResNet-34], [basic], [3, 4, 6, 3], [21.8M], [3.6],
    [ResNet-50], [bottleneck], [3, 4, 6, 3], [25.6M], [3.8],
    [ResNet-101], [bottleneck], [3, 4, 23, 3], [44.5M], [7.6],
    [ResNet-152], [bottleneck], [3, 8, 36, 3], [60.2M], [11.3],
  ),
  caption: [ResNet variants: block type, blocks per stage, parameters, and operations.],
)

In the first stage of every ResNet the resolution is not halved, because the stem's max-pool has already done it.

From 50 layers on, the *bottleneck block* replaces the two $3 times 3$ layers with $1 times 1$ (reduce) → $3 times 3$ → $1 times 1$ (expand), the same idea as in Inception. For 256 channels squeezed to 64, this takes about 70K weights, against 1.18M for two $3 times 3$ layers at 256 channels.

== Comparing Complexity
The comparison by Canziani, Culurciello and Paszke plots top-1 accuracy against operations, with circle size proportional to the number of parameters:
- *AlexNet:* Few operations, many parameters, lowest accuracy (about 55%).
- *VGG-16/19:* By far the most expensive (30–40 G-Ops) and largest (about 140M parameters), with accuracy around 71%.
- *GoogLeNet, ENet, ResNet-18:* Very efficient, just under 70% with few operations and parameters.
- *ResNet-50/101/152* and *Inception-v3*: high accuracy (about 76–78%) at moderate cost.
- *Inception-v4:* The best in the plot (about 80%). It combines _ResNet + Inception_.

#figure(
  image("asset/computer-vision-49.png", width: 90%),
  caption: [Top-1 accuracy of CNN architectures (left) and accuracy versus operations, with circle area showing the number of parameters (right).],
)

*Reading the plot:* The plot counts multiplications and additions separately, so VGG-16 appears at about 31 G-Ops, against the 15.3 GMACs obtained by counting layer by layer. Also, neither operations nor parameters determine the *actual speed*, which depends on memory access and parallelism.

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: (left, right, right, right, left),
    [*Network*], [*Layers*], [*Params*], [*Top-5 err.*], [*Distinctive idea*],
    [AlexNet], [8], [\~60M], [16.4%], [ReLU, dropout, data augmentation],
    [VGG], [16–19], [\~140M], [7.3%], [Depth with only $3 times 3$ filters],
    [GoogLeNet], [22], [\~5M], [6.7%], [Inception modules, $1 times 1$ bottlenecks, GAP],
    [ResNet], [152], [\~60M], [3.5%], [Residual connections],
  ),
  caption: [The four case studies at a glance.],
)

== Architectures After ResNet
- *DenseNet:* Each layer receives the concatenation of all previous feature maps in its block.
- *MobileNet:* _Depthwise separable_ convolutions, i.e. one $F times F$ filter per channel followed by a $1 times 1$ convolution. The cost is a fraction $1\/K + 1\/F^2$ of a standard convolution with $K$ filters, about 8–9× less for $F = 3$.
- *EfficientNet:* Scales depth, width and resolution together.
- *Vision Transformer:* Splits the image into patches and replaces convolution with self-attention.
- *ConvNeXt:* A CNN modernized with design choices from Transformers, and competitive with them.

#pagebreak()

= CNN Applications, Transfer Learning & Data Augmentation

== CNN Tasks and Applications
#figure(
  table(
    columns: (auto, 1fr),
    align: left,
    [*Task*], [*What the network does*],
    [Classification], [Assigns a label to the whole image],
    [Retrieval], [Finds similar images, typically by comparing CNN features],
    [Detection], [Locates each object with a bounding box and a class],
    [Segmentation], [Assigns a class to every pixel],
    [Captioning], [Generates a sentence: a CNN encodes the image and an RNN produces the words],
    [Video understanding], [Recognizes actions. The two-stream model combines a _spatial_ ConvNet on a single frame with a _temporal_ ConvNet on multi-frame optical flow, fusing their class scores. ActivityNet is a reference dataset],
  ),
  caption: [Computer vision tasks based on CNNs.],
)

#figure(
  image("asset/computer-vision-50.png", width: 90%),
  caption: [CNN tasks: classification, retrieval, detection, segmentation, captioning and video understanding.],
)

Notable applications:
- *Intelligent transportation:* Traffic sign recognition, detection of cars and pedestrians.
- *Style transfer:* Rendering a photograph in the style of a painting. The network weights are fixed and the optimization acts on the pixels.
- *Monitoring environmental changes:* Estimates from satellite images.
- *Medical imaging / healthcare:* Classification of benign and malignant skin lesions (epidermal, melanocytic, dermoscopy).

#figure(
  image("asset/computer-vision-51.png", width: 90%),
  caption: [Applications: intelligent transportation, style transfer, estimates from satellite imagery, and medical imaging.],
)

== Transfer Learning and Fine-Tuning
Training a CNN from scratch needs a lot of data. *Transfer learning* starts from a network trained on a large dataset (ImageNet) and adapts it to the target task with $K$ classes:

+ *Train on ImageNet* (or download a pretrained model).
+ *Small dataset:* Replace the last layer (FC-1000) with a new *FC-K*, reinitialize it and train *only that layer*. Freeze everything else. The CNN acts as a fixed feature extractor.
+ *Bigger dataset:* Replace the last layer and train *more of the top layers*, freezing the convolutional part.

#figure(
  image("asset/computer-vision-52.png", width: 80%),
  caption: [Transfer learning with VGG16: training on ImageNet (left), retraining only the last layer on a small dataset (center), training all the FC layers on a bigger dataset (right).],
)

=== Fine-Tuning Guidelines
Transfer works because layers near the input are *more generic* (edges, colors) and layers near the output are *more specific* to the original classes. What to do depends on two questions: how much data do you have, and how similar is it to the original dataset?

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    [], [*Very similar dataset*], [*Very different dataset*],
    [*Very little data*], [Use a linear classifier on the top layer], [This is bad… try a linear classifier on features from different stages],
    [*Quite a lot of data*], [Fine-tune a few layers], [Fine-tune a large number of layers],
  ),
  caption: [Fine-tuning guidelines.],
)

#figure(
  image("asset/computer-vision-53.png", width: 80%),
  caption: [From generic (bottom) to specific (top) layers, with the resulting fine-tuning strategies.],
)

*Practical advice:*
- Use a *smaller learning rate* for pretrained layers, since their weights are already good. The new layer can use a higher one.
- Train the new layer first, then unfreeze the others. Otherwise the large initial gradients of a random classifier can damage the pretrained features.
- Apply the *same preprocessing* used in pretraining (input size, mean and standard deviation).
- Frozen BatchNorm layers should usually stay in evaluation mode, or their running statistics will drift.

```python
model = torchvision.models.resnet18(weights="IMAGENET1K_V1")
for p in model.parameters():
    p.requires_grad = False                       # freeze everything
model.fc = nn.Linear(model.fc.in_features, K)     # new layer, trainable
```

=== Transfer Learning in Practice
Transfer learning with CNNs is *pervasive: it is the norm, not an exception*. In these examples a component is a CNN pretrained on ImageNet:
- *Object detection*, Fast R-CNN (Girshick, ICCV 2015): a ConvNet computes one feature map for the image. An RoI pooling layer extracts a fixed-size vector for each region of interest, and FC layers output the class (softmax) and the refined box (bbox regressor).
- *Image captioning*, CNN + RNN (Karpathy & Fei-Fei, CVPR 2015): the CNN encodes the image and conditions an RNN that generates the words from START to END.
- *Image tagging in social media (Johnson, Ballan, Fei-Fei, ICCV 2015):* Exploits weak labels. Metadata such as tags, GPS and groups on Flickr are used to find neighboring images. The CNN features of the image and of a sample of its neighbors are transformed, the neighbors' ones are pooled, and everything is combined to obtain the class scores.

#figure(
  image("asset/computer-vision-54.png", width: 80%),
  caption: [Fast R-CNN (left) and CNN + RNN image captioning (right): both use a CNN pretrained on ImageNet.],
)

#figure(
  image("asset/computer-vision-55.png", width: 80%),
  caption: [Image annotation exploiting metadata: neighbors found through tags, GPS and groups support the classification.],
)

== Data Augmentation
Training needs a lot of data, so we get creative and *augment* the original samples with transformations that change the pixels but not the label. We use random combinations of translation, rotation, scaling and stretching, color jittering, and even lens distortions.

=== Horizontal Flips
Mirror the image left to right. The label is unchanged and the dataset is effectively doubled.

#figure(
  image("asset/computer-vision-56.png", width: 80%),
  caption: [Horizontal flip: a different input with the same label.],
)

=== Random Crops and Scales
*Training*:
+ Pick a random $L$ in the range $[256, 480]$.
+ Resize the training image so that its short side is $L$.
+ Sample a random $224 times 224$ patch.

*Testing*, averaging the predictions over a fixed set of crops:
+ Resize the image at 5 scales: $\{224, 256, 384, 480, 640\}$.
+ For each size, use ten $224 times 224$ crops: 4 corners + center, plus their horizontal flips.

This gives $5 dot 10 = 50$ predictions per image.

#figure(
  image("asset/computer-vision-57.png", width: 40%),
  caption: [Random crops at different scales and positions.],
)

=== Color Jitter
- *Simple:* Randomize contrast and brightness.
- *Advanced (used in AlexNet):* Apply PCA to all the RGB pixels of the training set, sample a color offset along the principal component directions, and add it to all the pixels of a training image.

#figure(
  image("asset/computer-vision-58.png", width: 80%),
  caption: [Color jitter: change in contrast and brightness.],
)

*PCA jitter:* Let $bold(p)_i$ and $lambda_i$ be the eigenvectors and eigenvalues of the $3 times 3$ RGB covariance matrix. For each image, draw $alpha_i tilde cal(N)(0, 0.1^2)$ once and add to every pixel
$ [bold(p)_1, bold(p)_2, bold(p)_3] [alpha_1 lambda_1, alpha_2 lambda_2, alpha_3 lambda_3]^T $
This mimics natural changes in the intensity and color of the illumination.

*Augmentation must preserve the label:* A horizontal flip is harmless for dogs but wrong for text or for "turn left" signs. A 180° rotation turns a 6 into a 9. Strong color changes can remove the relevant signal in medical images. For detection and segmentation, boxes and masks must be transformed together with the image.

*Newer techniques:* Cutout / random erasing (mask a region), Mixup (blend two images and their labels), CutMix (paste a patch of another image and mix the labels), RandAugment (random sequences of operations).

Random augmentation belongs to the *training set only*. Test-time augmentation, as in ResNet above, is deterministic and trades computation for a small gain in accuracy.

#pagebreak()

= Object Detection and Segmentation

== From Classification to Localization Tasks
Image classification assigns one label to the whole image and says nothing about *where* things are. Other tasks add spatial information:

#figure(
  table(
    columns: (auto, 1fr, auto),
    align: left,
    [*Task*], [*Output*], [*Separates instances?*],
    [Classification], [One label for the image, no spatial extent], [No],
    [Semantic segmentation], [A class for every pixel: no objects, just pixels], [No],
    [Object detection], [A class and a bounding box for each object], [Yes],
    [Instance segmentation], [A class and a pixel mask for each object], [Yes],
  ),
  caption: [Computer vision tasks ordered by the spatial detail of their output.],
)

#figure(
  image("asset/computer-vision-60.png", width: 90%),
  caption: [Classification, semantic segmentation, object detection, and instance segmentation.],
)

== Semantic Segmentation
The goal is to *label each pixel* with a class. Instances are not differentiated: two adjacent cows form a single "cow" region.

=== Sliding Window Approach
For each pixel, extract the patch around it and classify the *center pixel* with a CNN. This is *very inefficient*: neighboring patches overlap almost completely, but their shared features are recomputed every time.

#figure(
  image("asset/computer-vision-61.png", width: 80%),
  caption: [Sliding window segmentation: each patch is processed independently to classify its center pixel.],
)

=== Fully Convolutional Networks (FCN)
The idea is to use only convolutional layers and predict *all pixels at once*:
$ underbrace(3 times H times W, "input") arrow underbrace(D times H times W, "convolutions") arrow underbrace(C times H times W, "class scores") arrow^"argmax" underbrace(H times W, "predictions") $
where $C$ is the number of classes. The network is trained with a *per-pixel cross-entropy* loss, i.e. a classification loss averaged over all pixels.

Keeping full resolution in every layer has two problems:
- *Receptive field:* It grows only linearly with depth. With $L$ conv layers $3 times 3$ it is $1 + 2L$, so seeing a large context requires many layers.
- *Cost:* Convolution on high-resolution feature maps is expensive.

The solution is to include *downsampling* and *upsampling* inside the network. Downsampling (pooling or strided convolution) enlarges the receptive field and reduces the cost, while upsampling brings the scores back to $H times W$. Resolution typically goes $H \/ 2 arrow H \/ 4 arrow H \/ 8$ and then back up symmetrically.

#figure(
  image("asset/computer-vision-62.png", width: 80%),
  caption: [Fully convolutional network with downsampling and upsampling inside the network.],
)

=== In-Network Upsampling
Upsampling (also called *unpooling*) increases the spatial size of a feature map. Three methods have no learnable parameters:
- *Bed of nails:* Copies each value to the top-left corner of its block and fills the rest with zeros.
- *Nearest neighbor:* Repeats each value over its whole block.
- *Bilinear interpolation:* Computes each output as a weighted average of the closest inputs in $x$ and $y$, giving smooth transitions.

For the same $2 times 2$ input, with a $4 times 4$ output:
$ mat(1, 2; 3, 4) arrow underbrace(mat(1, 0, 2, 0; 0, 0, 0, 0; 3, 0, 4, 0; 0, 0, 0, 0), "bed of nails") quad underbrace(mat(1, 1, 2, 2; 1, 1, 2, 2; 3, 3, 4, 4; 3, 3, 4, 4), "nearest neighbor") quad underbrace(mat(1.00, 1.25, 1.75, 2.00; 1.50, 1.75, 2.25, 2.50; 2.50, 2.75, 3.25, 3.50; 3.00, 3.25, 3.75, 4.00), "bilinear") $

Bilinear interpolation at position $(x, y)$ is
$ f_(x, y) = sum_(i, j) f_(i, j) max(0, 1 - |x - i|) max(0, 1 - |y - j|) $
where only the two closest neighbors along each axis have non-zero weight.

*Other common choices:*
- *Max unpooling:* Remembers the position of each maximum during max pooling and puts the value back there, filling the rest with zeros. It preserves boundaries better than bed of nails.
- *Transposed convolution:* A learnable upsampling. Each input value multiplies the filter, and the resulting copies are placed with the given stride and summed where they overlap.
- *Skip connections:* Early high-resolution features are combined with the upsampled ones (as in FCN and U-Net), recovering details lost during downsampling.

== Object Detection
Object detection means *recognizing* and *localizing* generic objects of various categories. The main challenges are illumination, viewpoint, deformations, and intra-class variability.

=== Detecting a Single Object
With a single object, localization can be treated as a *regression problem*. A CNN pretrained on ImageNet produces a feature vector, which feeds two branches:
- *"What":* A fully connected layer ($4096 arrow 1000$) gives the class scores, trained with a softmax loss.
- *"Where":* A fully connected layer ($4096 arrow 4$) gives the box coordinates $(x, y, w, h)$, trained with an L2 loss against the ground-truth box.

The two are combined in a *multitask loss*, a weighted sum with a hyper-parameter $lambda$ balancing the terms:
$ L = L_"class" + lambda L_"box" $

#figure(
  image("asset/computer-vision-63.png", width: 80%),
  caption: [Single object detection: classification and box regression share the same backbone and are trained with a multitask loss.],
)

*Problem:* An image can contain any number of objects, and each one needs 4 box coordinates plus a class. The number of outputs changes from image to image, while this network has a fixed output size.

=== Sliding Window Detection
Apply a CNN to many crops of the image and classify each crop as one of the objects or as *background*. The window must slide over *locations*, *scales*, and *window sizes* (aspect ratios).

#figure(
  image("asset/computer-vision-64.png", width: 80%),
  caption: [Sliding window detection: each crop is classified as an object category or background.],
)

*How many boxes are there?* A box of size $h times w$ has $(W - w + 1)(H - h + 1)$ possible positions in an $H times W$ image. Summing over all sizes:
$ sum_(h=1)^H sum_(w=1)^W (W - w + 1)(H - h + 1) = (H(H + 1)) / 2 dot (W(W + 1)) / 2 $
An $800 times 600$ image has about $5.8 dot 10^10$ boxes, i.e. *58 billion*, so evaluating all of them is impossible. (The lecture slides report 58M, but the formula gives billions.)

=== Region Proposals
Instead of testing every box, find a *small set of boxes likely to cover all objects*. Proposal methods are often based on heuristics, such as looking for "blob-like" regions, and are relatively fast: *Selective Search* gives about 2000 proposals in a few seconds on CPU. They are class-agnostic: they suggest where an object may be, not what it is.

#figure(
  image("asset/computer-vision-65.png", width: 80%),
  caption: [Region proposals: a small set of candidate boxes replaces the exhaustive search.],
)

== The R-CNN Family

=== R-CNN: Region-Based CNN
R-CNN combines region proposals with a CNN classifier:
+ Compute about 2000 *Regions of Interest* (RoIs) with a proposal method.
+ Warp each region to a fixed size ($224 times 224$).
+ Run *each region independently* through the CNN.
+ For each region, predict the class scores and a bounding box correction.
+ Use the scores to select which proposals to output.

#figure(
  image("asset/computer-vision-66.png", width: 80%),
  caption: [R-CNN: each proposed region is warped and processed independently by the CNN.],
)

*Bounding box regression:* Proposals are imprecise, so the network predicts a transform $(t_x, t_y, t_h, t_w)$ that corrects the proposal $(p_x, p_y, p_h, p_w)$ into the output box $(b_x, b_y, b_h, b_w)$:
$ b_x &= p_x + p_w t_x, quad & b_y &= p_y + p_h t_y \
  b_w &= p_w exp(t_w), quad & b_h &= p_h exp(t_h) $
- *Translation relative to the box size:* The same $t_x$ means a proportional shift for small and large boxes, so the target does not depend on scale.
- *Scale in log-space:* The exponential keeps width and height positive.
- *No correction:* With $t = 0$ the output is the proposal itself.

*Problem:* R-CNN is very slow, because it needs about 2000 forward passes per image. *Solution:* run the CNN *before* cropping.

=== Non-Maximum Suppression (NMS)
Detectors usually return several overlapping boxes for the same object. NMS removes the duplicates, separately for each class:
+ Select the box with the highest score and keep it.
+ Discard the remaining boxes whose overlap (IoU, defined below) with it exceeds a threshold.
+ Repeat with the boxes that are left.

Its weakness is crowded scenes, where it can delete correct boxes of distinct objects that overlap heavily.

=== Fast R-CNN
Fast R-CNN runs the *whole image* once through the CNN and crops the *features* instead of the pixels:
+ The *backbone* (AlexNet, VGG, ResNet, etc.) computes a feature map of the whole image.
+ The RoIs from the proposal method are projected onto the feature map, then *cropped and resized*.
+ A lightweight *per-region network* predicts the class and the box transform of each region.

Most of the computation is in the backbone, so it is *shared* among overlapping proposals. With AlexNet, for example, the five conv layers form the backbone and two FC layers form the per-region network.

#figure(
  image("asset/computer-vision-67.png", width: 80%),
  caption: [Fast R-CNN (left) runs the backbone once and crops features, while "slow" R-CNN (right) processes each region independently.],
)

=== Cropping Features: RoI Pooling
The per-region network needs inputs of fixed size, while proposals have any size. *RoI pooling* works as follows:
+ *Project* the proposal onto the feature map.
+ *Snap* it to the grid cells.
+ *Divide* it into a grid of roughly equal subregions.
+ Apply *max pooling* inside each subregion.

The output always has the same size, whatever the size of the proposal. The operation is differentiable with respect to the features, so the backbone can be trained together with the rest.

#figure(
  image("asset/computer-vision-68.png", width: 80%),
  caption: [RoI pooling: the proposal is projected, snapped to the grid, and max-pooled into a fixed-size output.],
)

*RoI Align:* Snapping introduces a misalignment between the region and its features. With a backbone stride of 16, an error of half a cell corresponds to 8 pixels in the image. RoI Align removes the rounding: it samples the feature map at regularly spaced real-valued points using *bilinear interpolation*. The gain is small for boxes but important for masks.

=== Faster R-CNN: Learnable Proposals
In Fast R-CNN the proposal method, which runs on CPU, becomes the bottleneck. Faster R-CNN replaces it with a *Region Proposal Network* (RPN) that predicts proposals directly from the backbone features. The rest is the same as Fast R-CNN: crop the features of each proposal and classify it.

*How the RPN works:* At each position of the feature map there are $K$ *anchors*, reference boxes with different scales and aspect ratios (9 in the paper). For each anchor the RPN predicts:
- An *objectness* score (object or background, without a class).
- A *box transform* that turns the anchor into a proposal, with the same parametrization used in R-CNN.

After NMS, the best-scoring proposals go to the second stage. In training, anchors with $"IoU" > 0.7$ with a ground-truth box are positive, those below $0.3$ are negative, and the others are ignored.

The network is trained with *four losses*: classification and box regression for the RPN, and classification and box regression for the final output.

#figure(
  image("asset/computer-vision-69.png", width: 60%),
  caption: [Faster R-CNN: the Region Proposal Network and the per-region stage share the same feature map.],
)

*Two-stage detector:* The first stage (backbone and RPN) runs once per image, the second (RoI pooling and prediction) once per proposal. *Single-stage* detectors such as YOLO, SSD, and RetinaNet skip the second stage and predict classes and boxes directly on a dense grid. They are usually faster, but must handle a strong imbalance between background and objects.

=== Comparison
#figure(
  table(
    columns: (auto, auto, 1fr, auto, auto),
    align: (left, left, left, right, right),
    [*Method*], [*Proposals*], [*CNN computation*], [*Test time*], [*mAP*],
    [R-CNN], [External], [Once per region (\~2000)], [49 s], [\~53%],
    [Fast R-CNN], [External], [Once per image + light per-region network], [2.3 s], [\~68%],
    [Faster R-CNN], [RPN (learned)], [Once per image + light per-region network], [0.2 s], [\~76%],
  ),
  caption: [The R-CNN family: test time per image and mAP on PASCAL VOC (mAP values read from the plot in the lecture).],
)

SPP-Net, which also shares the convolutional features across regions, takes 4.3 s. The 2.3 s of Fast R-CNN are mostly spent on region proposals, which is what the RPN removes.

#figure(
  image("asset/computer-vision-70.png", width: 60%),
  caption: [Test-time speed of the R-CNN family, in seconds per image.],
)

== Evaluating Object Detectors

=== Intersection over Union (IoU)
The overlap between a predicted box and a ground-truth box is measured with the *Intersection over Union*, also called Jaccard similarity or Jaccard index:
$ "IoU" = "area of intersection" / "area of union" in [0, 1] $
- $"IoU" > 0.5$: decent
- $"IoU" > 0.7$: pretty good
- $"IoU" > 0.9$: almost perfect

A prediction counts as a *true detection* if its IoU with a ground-truth box of the same class exceeds a threshold, typically $0.5$. Each ground-truth box can be matched only once: further detections of the same object are false positives.

#figure(
  image("asset/computer-vision-71.png", width: 60%),
  caption: [Overlap between prediction and ground truth, with $"IoU" = 0.51$.],
)

*Example:* Two $10 times 10$ boxes shifted horizontally by 5 pixels have intersection $50$ and union $100 + 100 - 50 = 150$, so $"IoU" = 0.33$. Even an overlap of half the box is below the $0.5$ threshold.

=== Precision, Recall, and Average Precision
$ "Precision" = "true detections" / "all detections", quad "Recall" = "true detections" / "all ground-truth objects" $

Each detection has a confidence score, and changing the score threshold moves along the *precision-recall curve*:
- *High threshold (reject almost everything):* Few mistakes, so high precision, but low recall.
- *Low threshold (accept everything):* Nothing is missed, so high recall, but low precision.
- *Ideal detector:* Precision and recall both equal to $1$.

The *Average Precision* (AP) summarizes the curve as the *area under it*, computed for each class. The *mean Average Precision* (mAP) is the average of the AP over all classes. The COCO benchmark also averages over IoU thresholds from $0.5$ to $0.95$, rewarding precise localization.

#figure(
  image("asset/computer-vision-72.png", width: 50%),
  caption: [Precision-recall curve: the area under the curve is the Average Precision.],
)

*For semantic segmentation* the same idea is applied to pixels: the IoU between predicted and ground-truth regions is computed for each class and then averaged (*mean IoU*).

== Instance Segmentation
Instance segmentation *detects all objects* in the image and *identifies the pixels* that belong to each of them. It is a hybrid of object detection, which separates instances, and semantic segmentation, which works on pixels. The approach is to perform object detection and then *predict a segmentation mask for each object*.

#figure(
  image("asset/computer-vision-73.png", width: 55%),
  caption: [Instance segmentation: the two cows have the same class but separate masks.],
)

=== Mask R-CNN
Mask R-CNN extends Faster R-CNN with a third branch, *mask prediction*, in parallel with classification and box regression. For each RoI:
+ *RoI Align* extracts aligned features.
+ The *box branch* predicts $C$ classification scores and $4 dot C$ box coordinates (one box per class).
+ The *mask branch*, a small fully convolutional network, predicts a $28 times 28$ mask for each of the $C$ classes, i.e. a $C times 28 times 28$ output.

At test time only the mask of the predicted class is kept. It is resized to the box and thresholded to obtain a binary mask.

#figure(
  image("asset/computer-vision-74.png", width: 80%),
  caption: [Mask R-CNN: RoI Align followed by the box branch and the mask branch.],
)

*Loss:* The mask term is added to the detection losses:
$ L = L_"class" + L_"box" + L_"mask" $
$L_"mask"$ is a per-pixel *binary* cross-entropy, computed only on the mask of the ground-truth class. Classes therefore do not compete within the mask: the classification branch decides *what* the object is, the mask branch only *which pixels* belong to it.

A video demo is available #link("https://www.youtube.com/watch?v=OOT3UIXZztE")[on YouTube].

#pagebreak()

= Sequential Data and Predictive Vision

== Sequential Data in Vision
Many vision problems involve *sequences* rather than single images: video archives, sports, video surveillance, self-driving cars, and human-robot interaction. Reference datasets include ActivityNet (action recognition) and EPIC-KITCHENS (first-person videos of kitchen activities).

A standard CNN maps one fixed-size input to one output. With sequences, input and output can have variable length:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: left,
    [*Type*], [*Input → output*], [*Example*],
    [One-to-one], [Image → label], [Image classification, object detection],
    [One-to-many], [Image → sequence of words], [Image captioning],
    [Many-to-one], [Video frames → class], [Action recognition],
    [Many-to-many (aligned)], [Frames → one output per frame], [Frame-level video classification],
    [Many-to-many (delayed)], [Frames → sequence of words], [Video captioning],
  ),
  caption: [Sequence processing problems, by type of input and output.],
)

In the delayed case the output starts only after the whole input has been read, so its length can differ from the input length.

#figure(
  image("asset/computer-vision-75.png", width: 80%),
  caption: [One-to-one, one-to-many, many-to-one, and many-to-many architectures.],
)

== Recurrent Neural Networks (RNNs)
An RNN has an *internal state* that is updated as the sequence is processed. At every time step it applies the recurrence
$ h_t = f_W (h_(t-1), x_t) $
where $h_t$ is the new state, $h_(t-1)$ the old state, $x_t$ the input at step $t$, and $f_W$ a function with parameters $W$. The *same function and the same parameters* are used at every time step, so the network handles sequences of any length with a fixed number of parameters. It is weight sharing over time, as convolution is weight sharing over space.

In the *vanilla RNN* (Elman network):
$ h_t = tanh(W_(h h) h_(t-1) + W_(x h) x_t), quad y_t = W_(h y) h_t $

#figure(
  image("asset/computer-vision-76.png", width: 80%),
  caption: [RNN unrolled over time: the same block is applied at every step, passing its state forward.],
)

=== Training and Vanishing Gradients
The unrolled RNN is a deep network with shared weights, trained with *backpropagation through time* (BPTT): the losses of all time steps are summed and the gradients flow back through the sequence. For long sequences the backward pass is truncated to a limited number of steps.

Going back $k$ steps multiplies the gradient $k$ times by $W_(h h)^T$ and by the derivative of $tanh$. The product tends to vanish, so the network forgets distant inputs, or to explode. *Gradient clipping* (rescaling the gradient when its norm is too large) controls explosion, while vanishing requires a different architecture.

=== Variants
- *Long Short-Term Memory (LSTM):* Adds a memory cell controlled by gates, which preserves information over long intervals.
- *Gated Recurrent Unit (GRU):* Similar to the LSTM, but with fewer gates, no separate cell, and fewer parameters.
- *Bidirectional RNN:* Combines two RNNs, one reading the sequence from left to right and one from right to left. It needs the whole sequence in advance, so it cannot be used to predict the future online.

*How an LSTM works:* Besides the hidden state $h_t$ there is a cell state $c_t$:
$ f_t &= sigma(W_f [h_(t-1), x_t]) quad & "(forget gate)" \
  i_t &= sigma(W_i [h_(t-1), x_t]) quad & "(input gate)" \
  o_t &= sigma(W_o [h_(t-1), x_t]) quad & "(output gate)" \
  tilde(c)_t &= tanh(W_c [h_(t-1), x_t]) quad & "(candidate values)" \
  c_t &= f_t dot.o c_(t-1) + i_t dot.o tilde(c)_t \
  h_t &= o_t dot.o tanh(c_t) $
The gates take values in $(0, 1)$ and decide what to forget, what to write, and what to output (biases omitted). The cell is updated by *addition*, so when $f_t approx 1$ the gradient flows through time almost unchanged. It is the same principle as the residual connections of ResNet.

== RNNs as Language Models
A language model estimates the probability of the *next word given the previous words*. For the training sentence "cat sat on mat", the following should be high:
- $P("cat" | "<start>")$
- $P("sat" | "<start>, cat")$
- $P("on" | "<start>, cat, sat")$
- $P("mat" | "<start>, cat, sat, on")$

At each time step:
- *Input:* The current word, encoded as a vector.
- *State:* $h_t$ summarizes all the words read so far.
- *Output:* A softmax over the $K$ words of the vocabulary plus a special `<end>` token.

The loss is the sum of the cross-entropies over the time steps. During training the input at each step is the *correct* previous word (*teacher forcing*), while at test time it is the word generated by the model.

#figure(
  image("asset/computer-vision-77.png", width: 80%),
  caption: [RNN language model on the sentence "cat sat on mat": each output is a distribution over the next word.],
)

*Machine translation* uses a sequence-to-sequence model: one RNN (encoder) reads the source sentence, and another (decoder) generates the translation from its final state.

== Image Captioning
The goal is to generate a short textual description of an image, by combining two networks:
- A *CNN* pretrained on ImageNet, without its last classification layer, encodes the image into a vector $v$.
- An *RNN* language model generates the words, *conditioned on the image*.

The conditioning can be an additional term in the hidden state, for instance at the first step:
$ h_0 = tanh(W_(x h) x_0 + W_(i h) v) $

*Generation at test time:*
+ Give the `<start>` token as input, with the state conditioned on the image.
+ *Sample* a word from the output distribution.
+ Use the sampled word as the next input and repeat ("hat").
+ Stop when `<end>` is sampled.

Always taking the most probable word (*greedy* decoding) does not guarantee the most probable sentence. *Beam search* keeps the $B$ best partial sentences at each step instead of only one.

#figure(
  image("asset/computer-vision-78.png", width: 75%),
  caption: [Caption generation: the image representation conditions the hidden state, and each sampled word becomes the next input.],
)

*Results and failure cases:* Captions are often accurate ("a cat is sitting on a tree branch"). Errors show that the model relies on frequent associations in the training data: a woman in a fur jacket is described as "holding a cat", and a person doing a handstand on a beach as "holding a surfboard".

#figure(
  image("asset/computer-vision-79.png", width: 80%),
  caption: [Failure cases of image captioning.],
)

*Limitation:* The whole image is compressed into a single vector. With *attention*, the decoder instead looks at a different weighted combination of image regions for each word.

== Predictive Vision: Trajectory Prediction
*Predictive vision* aims at anticipating what will happen next. Given a scene and an observed target, humans can easily guess the most likely future. Applications include retail, sports, robotics, and autonomous driving.

The task considered here is *trajectory prediction*: given the past positions of an agent, predict its future positions. Human motion depends mainly on two factors:
- The *dynamics of the active agents*, i.e. the agent's own motion and the other agents around it.
- The *semantics of the scene* (road, sidewalk, grass, buildings, etc.).

#figure(
  image("asset/computer-vision-80.png", width: 65%),
  caption: [The semantics of the scene constrain where and how agents move.],
)

=== Datasets and Protocol
Common datasets, all filmed from above:
- *ETH* (scenes ETH and HOTEL) and *UCY* (scenes ZARA1, ZARA2, and UNIV): Pedestrians.
- *Stanford Drone Dataset (SDD):* Pedestrians, cyclists, and other agents in outdoor campus scenes.

Each agent is represented by its $(x, y)$ coordinates. In ETH/UCY, sequences have 20 time steps (8 s, one every 0.4 s):
- *Observed:* 8 steps (3.2 s).
- *Predicted:* 12 steps (4.8 s).

At training time the full trajectory is available, while at test time the model sees only the observed part. The usual evaluation is *leave-one-out*: train on four scenes and test on the fifth.

=== Metrics
Let $p_t$ be the true position, $hat(p)_t$ the predicted one, and $T$ the number of predicted steps:
- *Average Displacement Error (ADE):* Mean distance over all predicted steps.
  $ "ADE" = 1/T sum_(t=1)^T norm(hat(p)_t - p_t)_2 $
- *Final Displacement Error (FDE):* Distance at the last step only.
  $ "FDE" = norm(hat(p)_T - p_T)_2 $
- *Negative Log-Likelihood (NLL):* Measures how well the ground truth fits the predicted *distribution*. It applies to probabilistic models.

ADE and FDE are in meters on ETH/UCY, and lower is better. FDE is usually larger than ADE, since errors accumulate over time.

*Multiple futures:* The future is uncertain (at a crossroads one can turn left or right), so generative models produce $K$ trajectories. They are evaluated with *$min_K$ ADE/FDE*, the error of the best one, typically with $K = 20$. This rewards diversity but says nothing about how plausible the other trajectories are, and it is not comparable with the error of a single prediction.

#figure(
  image("asset/computer-vision-81.png", width: 75%),
  caption: [ADE averages the error over all predicted steps, while FDE considers only the final position.],
)

=== Families of Approaches
- *Traditional:* Bayesian models and Kalman filtering, with explicit motion equations.
- *Current paradigm:* Deep neural networks (LSTMs, generative models, Transformers) that learn the dynamics from data.

== Navigation Maps and Knowledge Transfer
This approach combines a simple motion model with statistics about how agents use the scene.

=== Navigation Map
The scene is divided into patches. For each patch, and for each class of agent (pedestrian, cyclist), the *navigation map* $M$ stores handcrafted statistics from the training trajectories:
- *Popularity score:* How often the patch is crossed.
- *Routing score:* How likely the patch is to be a turning point, where agents change direction.
- *Histogram of Directions (HoD)* and *Histogram of Speeds (HoS)*.

#figure(
  image("asset/computer-vision-82.png", width: 80%),
  caption: [Navigation map: popularity, routing, and histograms of directions and speeds for each patch and agent class.],
)

=== Prediction Model
The state of the target at step $k$ contains position and velocity:
$ X_k = (P_k, V_k)^T, quad P_k = (x_k, y_k)^T, quad V_k = (Omega_k, Theta_k)^T $
where $Omega_k$ is the speed (magnitude) and $Theta_k$ the direction. From an initial state $X_0$, the model generates the future states $X_1, dots, X_T$:
$ P_(k+1) &= P_k + vec(Omega_k cos Theta_k, Omega_k sin Theta_k) + w_k \
  V_(k+1) &= Phi(P_k, V_k; M) $
- *Position:* It follows a *constant velocity* model within each step, with noise $w_k$.
- *Velocity:* It is updated by $Phi$, which uses the values of $M$ in the patch occupied by the target. This is what allows *non-linear* trajectories.

$Phi$ is defined in probabilistic terms with a *Dynamic Bayesian Network* (DBN).

=== Knowledge Transfer to New Scenes
A new scene has no observed trajectories, hence no navigation map. The assumption is that *scenes with a similar semantic context induce similar behaviors*, so the statistics can be transferred from similar patches of known scenes:
+ *Scene parsing:* Assign a semantic label to every region. The method is non-parametric and uses SIFT+LLC and GIST features with MRF inference.
+ *Context descriptor:* Describe each patch with a weighted concatenation of two parts:
  - *Global context:* The vector of distances between the patch and each semantic class.
  - *Local context:* The spatial configuration of the nearby patches, at multiple levels.
+ *Transfer:* Copy the navigation statistics from the training patches with the most similar descriptors.

#figure(
  image("asset/computer-vision-83.png", width: 65%),
  caption: [Local context: histograms of the semantic classes around a patch, at increasing distances.],
)

*Results:* Compared with linear prediction (LP) and inverse optimal control (IOC), the predicted paths follow the ground truth more closely in the examples shown. Transferred maps are noisier than those learned on the scene itself, but still lead to a plausible path.

#figure(
  image("asset/computer-vision-84.png", width: 80%),
  caption: [Popularity map, routing map, and predicted path with standard forecasting (top) and with knowledge transfer (bottom).],
)

== Context-Aware LSTMs
Each trajectory is modeled by an LSTM that reads the observed positions and then generates the future ones, using each prediction as the next input. A plain ("vanilla") LSTM treats every agent *independently*. Context is added with *pooling layers* that model two kinds of interaction:
- *Human-human:* Social pooling.
- *Human-space:* Navigation pooling and semantic pooling.

=== Social Pooling
Introduced by Social-LSTM. A grid of $N_o times N_o$ cells is centered on agent $i$, and the hidden states of the neighbors $cal(N)_i$ falling in the same cell are *summed*:
$ H_t^i (m, n) = sum_(j in cal(N)_i) bb(1)_(m n) [x_t^j - x_t^i, y_t^j - y_t^i] h_(t-1)^j $
where $bb(1)_(m n)$ is $1$ if neighbor $j$ is in cell $(m, n)$. The resulting $N_o times N_o times D$ tensor is embedded and given to the LSTM together with the position. In this way each agent knows *where* its neighbors are and, through their hidden states, *how* they are moving.

=== Social and Scene-Aware LSTM
Two scene-related inputs are added to social pooling:
- *Navigation pooling:* The $N_n times N_n$ crop of the navigation map around the agent, showing the most crossed areas.
- *Semantic pooling:* The $N_s times N_s times L$ crop of the semantic map around the agent, with one channel for each of the $L$ classes.

The embeddings are concatenated and fed to the LSTM, followed by an FC layer that outputs the next position.

#figure(
  image("asset/computer-vision-85.png", width: 80%),
  caption: [Social (top), navigation (middle), and semantic (bottom) pooling, combined as input to the LSTM.],
)

#figure(
  table(
    columns: 5,
    align: (left, center, center, center, right),
    [*Model*], [*Social*], [*Navigation*], [*Semantic*], [*ADE / FDE*],
    [Vanilla LSTM], [], [], [], [0.41 / 2.30],
    [S-LSTM], [✓], [], [], [0.40 / 2.20],
    [SN-LSTM], [✓], [✓], [], [0.37 / 2.01],
    [SS-LSTM], [✓], [], [✓], [0.36 / 1.99],
    [SNS-LSTM], [✓], [✓], [✓], [*0.36 / 1.81*],
  ),
  caption: [Average results on ETH/UCY: each source of context reduces the error.],
)

Social information alone helps only slightly. The scene brings the larger gain, especially on the FDE, since the layout of the space constrains the destination.

== Attentive Conditional-VRNN (AC-VRNN)
AC-VRNN is a *generative* model, so it can produce several plausible futures. It is based on three components:
- *Recurrent variational autoencoder (VRNN):* A VAE at each time step, connected through an RNN. A latent variable $z_t$ represents the uncertainty of the next *displacement*, and different samples of $z_t$ give different trajectories.
- *Belief maps:* The generation is conditioned on a prior map $b_(t-1)$. Around the agent, a local grid contains the probability of moving toward each cell, computed from the training trajectories with Gaussian weights that decrease with distance.
- *Attentive hidden state refinement:* A *graph neural network* models the interactions. Agents are nodes, and an attention mechanism learns the *relative weight* of each connected neighbor. The refined hidden state $h_t$ thus includes the behavior of the group.

Compared with social pooling, attention does not treat all neighbors in a cell alike: it learns which ones matter.

#figure(
  image("asset/computer-vision-86.png", width: 75%),
  caption: [Belief map (left) and graphical model of AC-VRNN (right).],
)

#figure(
  table(
    columns: 4,
    align: (left, right, right, right),
    [*Method*], [*ETH/UCY (avg)*], [*SDD*], [*inD*],
    [S-LSTM], [0.72 / 1.54], [–], [–],
    [S-GAN], [0.58 / 1.18], [0.65 / 1.26], [0.48 / 0.99],
    [SoPhie], [0.54 / 1.15], [–], [–],
    [STGAT], [0.44 / 0.91], [0.57 / 1.09], [0.48 / 1.00],
    [AC-VRNN], [*0.42 / 0.83*], [*0.51 / 0.90*], [*0.42 / 0.80*],
  ),
  caption: [ADE / FDE of AC-VRNN and previous methods.],
)

The S-LSTM values differ from those of the previous table because the two works use different evaluation settings: compare numbers only within the same table.

== Goal-Driven Prediction (Goal-SAR)
People move toward a destination. *Goal-driven* models first estimate *where* the agent wants to go, then predict *how* it gets there. Goal-SAR has two modules.

=== Temporal Backbone (SAR)
The Self-Attentive Recurrent backbone predicts one position at a time. The past positions are embedded by FC layers, processed with *self-attention*, and mapped to the next position, which is appended to the input for the following step. A noise vector $z tilde cal(N)(0, 1)$ makes the output stochastic, giving multiple futures.

Unlike an LSTM, which compresses the past into one state, self-attention accesses *all past time steps* directly and weights them by relevance.

=== Goal Module
+ A pretrained *segmentation network* extracts the semantic map of the scene.
+ The map is concatenated with the *motion history*, the observed positions drawn as heatmaps.
+ The *goal estimator*, an encoder-decoder network, outputs a *probability map* of the final position.
+ One or more goals are *sampled* from the map.
+ Each goal is given to the backbone, which generates a trajectory toward it.

The probability map can have several peaks so sampling different goals gives distinct and plausible futures. Training combines two losses, $cal(L)_"goal"$ on the probability map and $cal(L)_"traj"$ on the predicted trajectory.

#figure(
  image("asset/computer-vision-87.png", width: 90%),
  caption: [Goal-SAR: the goal module (2) estimates the destination, the temporal backbone (1) generates the trajectory.],
)

=== Results
#figure(
  table(
    columns: 5,
    align: (left, center, center, center, right),
    [*Method*], [*Social*], [*Image*], [*Goal*], [*ADE / FDE*],
    [Social-LSTM], [✓], [], [], [0.72 / 1.54],
    [Social-GAN], [✓], [], [], [0.58 / 1.18],
    [STAR], [✓], [], [], [0.26 / 0.53],
    [AgentFormer], [✓], [], [], [0.18 / 0.29],
    [PECNet], [✓], [], [✓], [0.29 / 0.48],
    [Y-net], [], [✓], [✓], [*0.18 / 0.27*],
    [SAR], [], [], [], [0.25 / 0.51],
    [Goal-SAR], [], [], [✓], [0.19 / 0.29],
  ),
  caption: [Average $min_20$ ADE / FDE on ETH/UCY, with the information used by each method.],
)

- *The goal is the key factor:* Adding it to SAR almost halves the FDE (from 0.51 to 0.29).
- *A simple backbone is competitive:* SAR uses neither social nor scene information, yet it outperforms many more complex models.
- *Goal-SAR is close to the state of the art* in the comparison without modeling social interactions.

== Other Predictive Tasks
- *Action progress and completion:* Estimating how far an ongoing action has advanced, and whether it has been completed.
- *Early action detection:* Recognizing an action from its first frames, while it is still in progress.
- *Action anticipation:* Predicting an action *before* it starts. The model encodes the observed part of the video and then decodes predictions at decreasing anticipation times.

EPIC-KITCHENS is a common benchmark for anticipation, with 55 hours of video and 2513 action classes, obtained by combining 125 verbs and 352 nouns.

#pagebreak()

= Embodied AI and Visual Navigation

== From Passive to Embodied Vision
In the traditional setting, a model receives images or videos and performs classification or regression. This is a *passive* scenario: the model extracts information from samples chosen by someone else.

This approach suffers from the *long tail* of real data: a few objects appear very often, while most appear rarely, so labeled examples for every category are hard to collect. Humans and animals instead learn perception *by acting and moving* in the world.

*Embodied AI* follows the same paradigm of *learning through interaction*:
- It is not just a model, but an *agent* that exists in a "physical" space, real or simulated.
- The agent explores a *partially observable* environment: it sees only what its sensors capture from its current position.
- Its actions change what it will observe next.

In practice the main focus is *robot navigation*, with robots equipped with RGB or RGB-D cameras.

=== Reinforcement Learning Setting
Agents are usually trained with *deep reinforcement learning*. At each step $t$ the agent receives an observation $o_t$, chooses an action $a_t$ with its *policy* $pi$, and receives a *reward* $r_t$. The goal is to maximize the expected discounted return:
$ max_pi EE [sum_t gamma^t r_t], quad gamma in [0, 1) $
Since the environment is partially observable, the policy needs a *memory* of the past, typically the hidden state $h_t$ of an RNN: $a_t tilde pi(a | o_t, h_t)$. In navigation, the reward typically includes a bonus for success, a term for getting closer to the goal, and a small penalty for each step.

#figure(
  image("asset/computer-vision-88.png", width: 55%),
  caption: [Embodied AI: the agent acts on the environment and receives observations and rewards.],
)

=== Simulators and Datasets
Training on real robots is slow, expensive, and risky, so agents are trained in simulation:
- *Datasets* are 3D scans of real environments (Matterport3D, Gibson, Replica, HM3D).
- *Simulators* render what the agent sees and apply its actions (Habitat, AI2-THOR, Gibson).
- *Tasks* are defined on top of the simulator.

Transferring an agent from simulation to a real robot (*sim-to-real*) remains difficult, because of noisy sensors and imprecise movements.

=== Episodes and Actions
An *episode* is a sequence of actions concluded by `STOP`. A *step* is a single action:
- `MOVE_FORWARD` by 25 cm
- `TURN_LEFT` by 30°
- `TURN_RIGHT` by 30°
- `STOP`, which ends the episode

*GPS and compass* give position and orientation *relative to the starting point*, which has coordinates $[0, 0, 0 degree]$. The agent does not know its absolute position in the building.

== Navigation Tasks
#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: left,
    [*Task*], [*Goal*], [*Example*],
    [Point Goal (PointNav)], [Reach a given coordinate], [Distance 3.4 m, angle 75°],
    [Object Goal (ObjectNav)], [Find an object of a given category], ["Find a chair"],
    [Instance Image (InstanceImageNav)], [Find the exact object shown in a picture], [Photo of a specific bed],
    [Vision-and-Language (VLN)], [Follow instructions in natural language], ["Exit the room, then turn left"],
    [Embodied Question Answering (EQA)], [Explore to answer a question], ["Where is the TV located?"],
    [Social Navigation (SocialNav)], [Reach a coordinate among moving people], [PointNav in a crowded house],
  ),
  caption: [Main embodied navigation tasks.],
)

PointNav mainly tests geometric skills, such as avoiding obstacles. ObjectNav also requires *semantics*: recognizing the object and knowing where it is likely to be (an oven is in the kitchen).

#figure(
  image("asset/computer-vision-89.png", width: 65%),
  caption: [Point Goal navigation: from the observations and the relative goal position, the agent chooses the next action.],
)

=== Metrics
- *Success Rate (SR):* The fraction of episodes in which the agent reaches the target. In SocialNav the episode must also be free of collisions with people.
- *Success weighted by Path Length (SPL):* Measures the *efficiency* of the path by comparing it with the shortest one:
  $ "SPL" = 1/N sum_(i=1)^N S_i l_i / max(p_i, l_i) $
  where, for episode $i$, $S_i in {0, 1}$ indicates success, $l_i$ is the length of the shortest path, and $p_i$ the length of the path taken. Each episode contributes $0$ if it fails and $1$ if the path is optimal.
- *Distance to Goal (DTG):* The final distance from the target (lower is better).

*Example:* If the shortest path is 5 m and the agent succeeds after 10 m, the episode contributes $5 \/ 10 = 0.5$. SPL is never higher than SR.

== Semantic Maps for Object Navigation
How can high-level semantic information help the agent? The main idea is to *build a map while exploring*, storing not only free space and obstacles but also the detected objects.

=== Goal-Oriented Semantic Exploration
A *modular* approach, with learned and classical components:
+ *Semantic mapping:* Objects segmented in the RGB image are projected onto a top-down map using depth and pose.
+ *Goal-oriented semantic policy:* A policy trained with RL looks at the map and the target category, and chooses a *long-term goal*, i.e. where to search.
+ *Local policy:* A deterministic path planner computes the actions to reach the long-term goal.

Learning is limited to deciding *where* to go, while planning handles *how*. This needs less training data than an end-to-end policy.

#figure(
  image("asset/computer-vision-90.png", width: 80%),
  caption: [Goal-oriented semantic exploration: semantic mapping, long-term goal selection, and local planning.],
)

*Allocentric semantic maps:* A related approach learns the map *end-to-end*. Features extracted from the *egocentric* views (what the agent sees) are projected into a spatial memory, which is decoded into an *allocentric* (top-down, independent of the agent's position) segmentation. Maps are saved and reused for ObjectNav.

=== Reusing Knowledge Across Episodes
Most agents start each episode from scratch, even in an environment they have already visited. This approach builds a *reusable knowledge base*, combining semantic information, common-sense priors, and previously acquired knowledge:
- *New environment:* Explore it and build the knowledge base.
- *Known environment:* Use the knowledge base to go directly to the target.

The model has three stages:
+ *Knowledge extraction:* A segmentation module detects the objects, a *state creator* summarizes the current situation, and a map builder updates the geometric map.
+ *Knowledge modeling:* An *abstract model*, a graph whose nodes are states and whose edges are actions, is stored together with the map.
+ *Reasoning:* If the goal object is in the abstract model, the *model reasoner* returns its position. Otherwise, a *global policy* chooses where to explore. A path planner produces the actions.

#figure(
  image("asset/computer-vision-91.png", width: 80%),
  caption: [Knowledge extraction, modeling, and reasoning for object navigation with a reusable knowledge base.],
)

== Social Navigation
The previous scenarios are *static*. Real robots share the space with people, so they must consider human *safety* and *interactions*.

*Task:* SocialNav is similar to PointNav, but a number of people move in the environment, and the episode *ends if the agent hits a person*.

#figure(
  table(
    columns: 4,
    align: (left, right, right, right),
    [*Dataset*], [*Training scenes*], [*Validation*], [*Test*],
    [Gibson4+], [64 (50k episodes each)], [8], [14],
    [HM3D-S], [800 (10k episodes each)], [30], [70],
  ),
  caption: [Social Navigation benchmarks. HM3D-S is the larger one, built on top of HM3D.],
)

*Baseline:* A recurrent policy receiving only depth, GPS, and compass. It has *no explicit social information*, so any behavior toward people must emerge from the reward alone.

=== Proximity-Aware Tasks
The idea is to teach the agent to *predict where people are and will be*, through auxiliary tasks trained together with the policy. Two *social features* are computed by the simulator:
- *Risk value (short range):* A scalar based on the distance $d_t$ from the *closest* person. It is $0$ beyond $k$ meters and $1$ at the moment of collision
  $ r_t = max(0, 1 - d_t / k) $
- *Proximity compass (long range):* The space around the agent is divided into *sectors*, each with a value indicating how close the nearest person in that direction is. It encodes both distance and direction.

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align: horizon,
    image("asset/computer-vision-92a.png", width: 80%), // slide 36, risk value
    image("asset/computer-vision-92b.png", width: 100%), // slide 36, proximity compass
  ),
  caption: [Social features: risk value (left) and proximity compass (right).],
)

*Auxiliary tasks:* The agent must predict the social features from the current step to $k$ steps in the future, given its internal state and the actions it will perform from $t$ to $t + k$. In this way its representation includes the *dynamics* of people, not only their current position.

*Architecture:*
+ A visual backbone encodes the egocentric RGB-D images, and a position encoder encodes GPS and compass.
+ A *recurrent state encoder* contains several recurrent units (RUs), one per auxiliary task. Each one maintains its own *belief* about the environment.
+ For each task, a GRU receives the belief and the sequence of actions, and a linear layer predicts the social feature at each future step.
+ A *state attention* module fuses the beliefs of all the units, and the policy samples the action.

*Privileged information only in training:* The true positions of people are used only to compute the auxiliary losses. At test time the agent relies on its own sensors, so it could run on a robot that does not know where people are.

"Generic" self-supervised tasks can be added, such as predicting future observations from the actions (contrastive predictive coding) or the actions from the observations (inverse dynamics).

#figure(
  image("asset/computer-vision-93.png", width: 90%),
  caption: [Proximity-aware model: social features from the simulator supervise the auxiliary tasks of the policy.],
)

=== Results
#figure(
  table(
    columns: (1fr, auto, auto, auto, auto, auto, auto),
    align: (left, right, right, right, right, right, right),
    [], table.cell(colspan: 3, align: center)[*Gibson4+*], table.cell(colspan: 3, align: center)[*HM3D-S*],
    [*Model*], [*SR*], [*SPL*], [*Coll.*], [*SR*], [*SPL*], [*Coll.*],
    [Baseline (depth)], [72.7], [47.4], [24.4], [62.8], [36.7], [29.3],
    [Baseline + RGB], [74.3], [44.8], [23.8], [61.4], [34.8], [29.2],
    [Generic aux. tasks], [73.4], [52.1], [23.4], [63.6], [42.3], [24.8],
    [Social tasks], [76.6], [52.8], [20.5], [68.4], [45.8], [*21.7*],
    [Social + generic tasks], [*77.2*], [*55.2*], [*19.5*], [*70.2*], [*47.6*], [22.1],
  ),
  caption: [Social Navigation results in %. "Coll." is the rate of episodes ending with a human collision (lower is better).],
)

Social tasks increase success and reduce collisions compared with the baselines, and combining them with generic tasks gives the best overall results. The gain is larger on HM3D-S, the larger benchmark. Even so, about one episode in five still ends with a collision.

=== Fine-Grained Evaluation of Encounters
SR and SPL do not explain *why* and *where* an agent collides. A dedicated protocol classifies human-agent *encounters* by trajectory and visibility:
- *Frontal approach:* The agent and a person move toward each other.
- *Intersection:* The two paths cross at about 90°.
- *Blind corner:* The agent approaches a corner and suddenly sees a person. This is the hardest class.
- *Person following:* The agent moves behind a person.

#figure(
  image("asset/computer-vision-94.png", width: 55%),
  caption: [The four classes of human-agent encounter.],
)

For each class the protocol measures:
- *Number of encounters.*
- *Encounter Survival Rate (ESR):* Fraction of encounters concluded without a human collision.
- *Average Linear Velocity (ALV):* Speed of the agent during the encounter.
- *Average Distance (AD):* Distance between the agent and the person.

ALV and AD can also be measured at normalized time intervals (ALV\@T, AD\@T), to see how behavior evolves during the encounter.

*Two behaviors emerge:*
- *Encounter elusion:* Few encounters, medium ESR. The agent tends to stay away from people.
- *Encounter avoidance:* Many encounters, high ESR. The agent meets people but handles the situation safely. The best model (social + generic tasks) belongs to this group.

At blind corners the best model generally keeps a larger distance than the baseline and moves with a more stable speed. Typical failures are agents that get stuck and collisions with people.

*Following work:* A two-stage method first trains the policy using the true human trajectories, encoded in a latent vector $z$. It then learns to *infer $z$ from the history* of the agent's own perceptions and actions, so that human trajectories are not needed at test time.

== TANGO: Training-Free Agents for Open-World Tasks
The previous agents are trained for one task. TANGO handles *many tasks without task-specific training*, by using a *Large Language Model* (LLM) to combine existing modules.

=== Visual Programming
The idea comes from *VisProg* and *ViperGPT*, which answer complex questions about images. An LLM does not answer directly but *writes a program* that calls vision modules (detector, VQA, classifier), and the program is then executed. The advantages are:
- *Compositionality:* New tasks are solved by recombining modules.
- *Interpretability:* The program shows each reasoning step, so errors can be located.
- *No training:* Modules are pretrained and used as they are.

TANGO extends the approach from single images to an agent that *moves* in a 3D environment. It is a *neuro-symbolic* system: neural modules for perception and movement, a symbolic program for reasoning.

#figure(
  image("asset/computer-vision-95.png", width: 55%),
  caption: [TANGO: an LLM turns a request into a sequence of primitives executed in the scene.],
)

=== Program Generation
+ The LLM (GPT-3.5) receives the user request and a few *in-context examples* (about 10) of instructions with their programs.
+ It generates a new program as a *planner*.
+ A *program interpreter* parses the program and runs it step by step.
+ The resulting actions are executed in the environment.

For the question "Where is the TV located?", the program is similar to:
```python
while not STOP:
    NAV  = NAVIGATE(target='tv')
    DET  = DETECT(object='tv')
    CLS  = CLASSIFY(object=DET, categories=[...])
    STOP = EVAL(expr="'stop' if CLS else 'navigate'")
ANS = VQA(question='which room is the tv located in?')
```
The LLM also contributes *common sense*: to find a shower curtain, the program first looks for the bathroom.

#figure(
  image("asset/computer-vision-96.png", width: 90%),
  caption: [Program generation from in-context examples, and execution in the 3D environment.],
)

=== Modules
#figure(
  table(
    columns: (auto, 1fr),
    align: left,
    [*Type*], [*Modules*],
    [Navigation], [A pretrained PointNav model, used as the basic primitive to reach any point, plus `explore_scene`, `navigate_to`, turning and looking around],
    [Vision and language], [`detect` (open-set detector), `classify` (open-set classifier), `match` (feature matching between images), `answer` (visual question answering), `segment`, `select`],
    [Logic], [`eval` (evaluates an expression), `count` (counts detections), `is_found`, `return` (ends the episode)],
    [Map and memory], [`map` (exploration map based on VLFM) and a memory module],
  ),
  caption: [Modules available to the programs generated by TANGO.],
)

"Open-set" means that the modules accept any category described in text, not a fixed list of classes.

=== Exploration with Vision-Language Frontier Maps (VLFM)
To find an object in an unknown environment, the agent must decide where to explore. A *frontier* is a boundary between explored free space and unexplored space. A greedy strategy goes to the closest frontier, whereas VLFM goes to the *most promising* one:
+ *Frontier map:* Depth and odometry are used to build an obstacle map and extract the frontiers.
+ *Value map:* A vision-language model (BLIP-2) computes the *cosine similarity* between the current RGB image and a text prompt such as "Seems like there is a bed ahead". The score is written on the map, over the area in the field of view.
+ *Selection:* The frontier with the highest value becomes the next waypoint, reached with the PointNav model.
+ The process repeats until the target is detected.

It is *zero-shot*: no training on the object navigation task is required.

#figure(
  image("asset/computer-vision-97.png", width: 65%),
  caption: [VLFM: the value map ranks the frontiers according to their similarity with the target.],
)

=== Memory
In sequential tasks the agent receives several goals in the same environment. TANGO *stores what it has already seen* and, for each new goal, first checks whether the memory contains a good match:
- *Match found:* Navigate directly to that location.
- *No match:* Explore the frontiers as usual.

For example, a carpet or a freezer seen while looking for the refrigerator can later be reached without a new exploration.

#figure(
  image("asset/computer-vision-98.png", width: 75%),
  caption: [Memory in a sequence of four goals: for the second and third, the target is retrieved from memory.],
)

=== Results
#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    align: (left, left, right, right),
    [*Task*], [*Method*], [*SR (%)*], [*SPL (%)*],
    [ObjectNav], [L3MVN (best previous zero-shot)], [50], [23],
    [], [OVRL2 (trained)], [65], [28],
    [], [TANGO], [51], [25],
    [InstanceImageNav], [Mod-IIN], [56], [23],
    [], [TANGO], [32], [15],
    [Lifelong navigation (GOAT-Bench)], [SenseAct-NN Skill Chain], [29.5], [11.3],
    [], [Modular GOAT], [24.9], [17.2],
    [], [TANGO], [32.1], [16.5],
  ),
  caption: [Navigation results of TANGO compared with selected methods.],
)

- *ObjectNav:* Best among the zero-shot methods, but still below the best trained ones.
- *InstanceImageNav:* Better than some trained methods, but far from the best.
- *GOAT-Bench:* A sequence of goals given as category, text, or image. TANGO has the highest success rate, thanks also to the memory.
- *Embodied Question Answering:* On OpenEQA, with more than 1600 open-vocabulary questions, TANGO scores 37.2, close to the best LLM-based method (38.1), while humans reach 85.1. The task is far from solved.

=== Failure Cases and Limitations
Because the system is modular, failures can be traced back to a component:
- *Classification:* A sofa is misclassified because of a mirror.
- *Matching:* The similarity threshold is not suited to the target image.
- *Detection:* The object is not detected, or its distance is estimated incorrectly.
- *Program generation:* The LLM produces a wrong program. This is much more frequent in question answering (18.1% of failures) than in navigation (4.2%), where programs are simpler.

*Take-home messages:*
- A training-free modular system achieves strong performance on several compositional tasks.
- It can struggle with very complex or ambiguous prompts.
- Memory is essential for sequential tasks.

== Open Directions
- *Long-tail objects:* Text alone encodes rare objects poorly. IMPRINT enriches the query with *images* of the object, giving richer features for matching.
- *Personalization:* Requests may refer to a specific person's belongings, such as "find Lily's backpack". Personal-3D is a benchmark for agents that must link objects to people through a description of the scene.
- *Vision-and-language navigation:* Extending these systems to long and detailed instructions.

#pagebreak()