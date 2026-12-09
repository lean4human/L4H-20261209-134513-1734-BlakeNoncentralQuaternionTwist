# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Blake’s Conjecture 5.2 on Noncentral Twists of Quaternion Sequences

## Original statement

    Prove or disprove Blake’s Conjecture 5.2. No sequence of length \(M\ge 2\) over \(Q_8\) has type \(u\) for any \(u\in\{\pm i,\pm j,\pm k\}\).

## Source or original work

    Sam Blake, A Recursive Construction of Perfect and Odd Perfect Sequences of Unbounded Length over the Unit Quaternions, arXiv:2611.19627v1 (14 November 2026), DOI 10.48550/arXiv.2611.19627. Conjecture 5.2, p. 8. The right-twisted extension and the type condition are defined in Definition 2.1, p. 4.

## Definitions and assumptions

    Let \(M\ge 2\) be an integer and \(s=(s_0,\ldots,s_{M-1})\) a sequence over \(Q_8=\{\pm1,\pm i,\pm j,\pm k\}\). Let \(u\in\{\pm i,\pm j,\pm k\}\). The right \(u\)-twisted extension \(E_u[s]\) is defined on all of \(\mathbb Z\) by
    \[
    E_u[s]_{qM+r}=s_r u^q,\qquad q\in\mathbb Z,\quad 0\le r<M.
    \]
    The corresponding twisted autocorrelation is
    \[
    \vartheta_s^u(\tau)=\sum_{r=0}^{M-1}s_r\big(E_u[s]_{r+\tau}\big)^*,\qquad \tau\in\mathbb Z,
    \]
    where \({}^*\) denotes quaternion conjugation. A sequence has type \(u\) if \(\vartheta_s^u(\tau)=0\) at every integer shift \(\tau\) with \(M\nmid\tau\).
