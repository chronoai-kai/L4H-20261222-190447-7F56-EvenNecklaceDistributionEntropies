# Entropies of the even necklace distributions

## Original statement

For every even $n\ge 4$, under the $n$-necklace distribution each of $a$ and $b$ is uniform on its $n$ values, the pair $(a,b)$ is uniform on its $2n$ values of positive probability, and $H(a)=H(b)=\log n$ and $H(ab)=\log(2n)$.

## Source or original work

Laszlo Csirmaz and Elod P. Csirmaz, arXiv 2612.04559 version 2, Section 8, second paragraph, page 25, with Section 3, pages 9 to 10.

## Definitions and assumptions

The $n$-necklace distribution gives probability $\frac{1}{2n}$ to each pair with $b\equiv a$ or $b\equiv a+1\pmod n$ and probability $0$ to the other pairs. Entropies use natural logarithms with $0\log 0=0$, as in Section 2, and $H(ab)$ is the entropy of the pair.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 8, The Ingleton score of the necklace distribution, introduction before Section 8.1

https://arxiv.org/pdf/2612.04559v2

Paper 6b2a2e67c055d8e48efa9c48 / 3 / s8intro

SHA-256: 536f79cf4a62d4d96463ae48757beb94d6ef9ef156bd05e6f74aa122e0f3ccc0

Page 25, Section 8, second paragraph, last two sentences, uniform marginals and entropies of the necklace distribution

Consequently, both a and b take n values with equal probability, and ab takes 2n values with equal probability. Thus, H(a) = H(b) = log n, and H(ab) = log(2n).
