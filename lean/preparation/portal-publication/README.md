# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gürses and Pekcan’s four-soliton conjecture for higher-order Hirota bilinear forms

## Original statement

    For $k=0,1,2,\ldots$, consider the Hirota bilinear equation
    
    $$
    D_x(D_x^3+\alpha_1 D_t+\alpha_2 D_y)^{2k+1}\{f\cdot f\}=0.
    $$
    
    Write $p=(p_1,p_2,p_3,p_4)$ with $p_i=(\kappa_i,\omega_i,\ell_i)\in\mathbb{R}^3$, and use the polynomial
    
    $$
    P_k(\kappa,\omega,\ell)=\kappa(\kappa^3+\alpha_1\omega+\alpha_2\ell)^{2k+1}.
    $$
    
    The four-soliton condition is the equation $\mathcal{F}_k(p)=0$, where
    
    $$
    \mathcal{F}_k(p)=
    \sum_{\substack{\sigma\in\{\pm1\}^4\\ \sigma_1=1}}
    \left(\prod_{i=1}^4 \sigma_i\right)P_k\!\left(\sum_{i=1}^4 \sigma_i p_i\right)\prod_{1\le i<j\le4} P_k(\sigma_i p_i-\sigma_j p_j).
    $$
    
    In the displayed expansion (1.5) of the paper, the last factor of the fifth term is read as $P_k(p_1+p_2+p_3-p_4)$, the factor for the sign vector $(+,+,+,-)$ in this sum.
    
    Prove that for every allowed pair $(\alpha_1,\alpha_2)$, $\mathcal{F}_0(p)=0$ for every $p$ satisfying the dispersion relation. For each allowed pair and each integer $k\ge1$, prove that there exists such a $p$ with $\mathcal{F}_k(p)\ne0$.

## Source or original work

    Metin Gürses and Aslı Pekcan, Higher order Hirota bilinear forms, arXiv:2511.18466v1, 23 November 2025. DOI 10.48550/arXiv.2511.18466. §2.2, Lemma 2.3 and the sentence introducing it as a conjecture after Remark 3, p. 10. The bilinear form and dispersion relation are (2.31)–(2.32), p. 8. The eight-term four-soliton test is (1.5), p. 3.

## Definitions and assumptions

    The coefficients $\alpha_1,\alpha_2$ are real and $(\alpha_1,\alpha_2)\ne(0,0)$. The four real parameter vectors satisfy the dispersion relation
    
    $$
    \kappa_i^3+\alpha_1\omega_i+\alpha_2\ell_i=0\qquad (1\le i\le4).
    $$
    
    This is the form of (2.32) before dividing by $\alpha_1$, so it also covers $\alpha_1=0$.
